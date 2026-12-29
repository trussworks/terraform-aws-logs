.PHONY: target_lock
target_lock:
	terraform providers lock \
  		-platform=windows_amd64 \
  		-platform=darwin_amd64 \
  		-platform=darwin_arm64 \
  		-platform=linux_amd64

.PHONY: docs
docs:
	terraform-docs -c .terraform-docs.yml .

.PHONY: fmt
fmt:
	terraform fmt

.PHONY: lint
lint:
	tflint --init
	tflint

.PHONY: test
test:
	terraform init -backend=false
	terraform test

.PHONY: trivy
trivy:
	trivy config .

.PHONY: validate
validate:
	terraform init -backend=false
	terraform validate
