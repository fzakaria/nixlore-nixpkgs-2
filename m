From: "scvalex" <scvalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] kubernetes: fix breakage introduced by upgrade to 1.22
Date: Fri, 13 Aug 2021 17:03:14 +0000
Message-ID: <133793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133793
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Motivation for this change

Kubernetes was broken on master by the upgrade to 1.22 in #132759.

#### Problem 1: --kubelet-https flag was removed

Error in the test logs:
```
machine1 # [   22.006042] kube-apiserver[896]: Error: unknown flag: --kubelet-https
```
Indeed, the kubelet-https flag was removed in 1.22: [commit](https://github.com/kubernetes/kubernetes/commit/5d186d0d0c1a2c350c5c6b9cfc58cd3718d5df32). In case anyone's wondering, there's nothing in the kubernetes [release notes](https://github.com/kubernetes/kubernetes/blob/master/CHANGELOG/CHANGELOG-1.22.md) about this.

The fix is to just remove that option (which defaults to `true`) from `apiserver.nix`.

#### Problem 2: rbac.authorization.k8s.io/v1beta is not beta anymore

Error in test logs:
```
machine1 # [ 1132.701735] kube-addon-manager-pre-start[11156]: unable to recognize "/nix/store/6vznaz5xq5kkjacavq0xgyzvc4n5r22l-flannel-cr.json": no matches for kind "ClusterRole" in version "rbac.authorization.k8s.io/v1beta1"
machine1 # [ 1132.705274] kube-addon-manager-pre-start[11156]: unable to recognize "/nix/store/081psb0ddvkpyh75kp2s4bqs611l9q85-flannel-crb.json": no matches for kind "ClusterRoleBinding" in version "rbac.authorization.k8s.io/v1beta1"
```
Indeed, if we look at the release notes, then follow the link to the blog post, then follow the link to the updated blog post, then follow the link to the deeply buried [Deprecated API Migration Guide](https://kubernetes.io/docs/reference/using-api/deprecation-guide/#v1-22), we will find the warning that `ClusterRole` and `ClusterRoleBinding` are no longer beta.

The fix is to replace `rbac.authorization.k8s.io/v1beta1` in the flannel addon with `rbac.authorization.k8s.io/v1`.

### Things done

- [X] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [X] other Linux distributions
- [X] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [X] (Package updates) Added a release notes entry if the change is major or breaking
  - [X] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/133793
base-commit: c93884185aae0b1ccbab6766482c5629b1b9cbd2
