From: "jakuzure" <jakuzure@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kubebuilder/operator-sdk can't create API- go-1.16.9/share/go/src/net/cgo_linux.go:12:8: no such package located
Date: Mon, 25 Oct 2021 23:06:42 +0000
Message-ID: <142905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142905
X-GitHub-Login: jakuzure
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Trying to follow the example at https://sdk.operatorframework.io/docs/building-operators/golang/tutorial/ fails when trying to create an api.

### Steps To Reproduce
Steps to reproduce the behavior:
1. operator-sdk init --domain example.com --repo github.com/example/memcached-operator (this works)
2. operator-sdk create api --group cache --version v1alpha1 --kind Memcached --resource --controller (fails for me)
3. error

### Expected behavior
Scaffolding should work and not result in an error.

### Logs
```
❯ operator-sdk create api --group cache --version v1alpha1 --kind Memcached --resource --controller
Writing kustomize manifests for you to edit...
Writing scaffold for you to edit...
api/v1alpha1/memcached_types.go
controllers/memcached_controller.go
Update dependencies:
$ go mod tidy
Running make:
$ make generate
go: creating new go.mod: module tmp
Downloading sigs.k8s.io/controller-tools/cmd/controller-gen@v0.6.1
go get: added sigs.k8s.io/controller-tools v0.6.1
/home/jakuzure/tmp/bin/controller-gen object:headerFile="hack/boilerplate.go.txt" paths="./..."
/nix/store/540ihg6hqyyzysnmxbs1smzb4l6s2dz5-go-1.16.9/share/go/src/net/cgo_linux.go:12:8: no such package located
Error: not all generators ran successfully
run `controller-gen object:headerFile=hack/boilerplate.go.txt paths=./... -w` to see all available markers, or `controller-gen object:headerFile=hack/boilerplate.go.t
xt paths=./... -h` for usage
make: *** [Makefile:82: generate] Error 1
Error: failed to create API: unable to run post-scaffold tasks of "base.go.kubebuilder.io/v3": exit status 2
```
### Additional context
Add any other context about the problem here.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/142905
