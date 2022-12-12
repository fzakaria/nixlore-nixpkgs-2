From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kubebuilder: needs kubebuilder-tools
Date: Mon, 12 Dec 2022 09:22:48 +0000
Message-ID: <205741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/205741
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
as described in kubernetes-sigs/kubebuilder#1397, we are currently missing some runtime dependencies for `kubebuilder`. nixpkgs does package `etcd` and `kubectl`, so the real issue is around `kube-apiserver` on darwin.

### fod
to best align with what upstream tooling does, and sync package versions with kubernetes, we could fetch precompiled binaries from gcs:
```
https://storage.googleapis.com/kubebuilder-tools/kubebuilder-tools-${version}-${os}-${arch}.tar.gz
```
- version: probably best to pin this to the kubernetes version?
- os: darwin, linux
- arch: amd64, arm64, or ppc64le

### kubernetes
if we prefer to exclusively build these tools, we should probably break `kube-apiserver` out of kubernetes at least on darwin. (I have confirmed this works experimentally.) if other tools can be used on their own the also currently live in kubernetes, now may be a good time to break that up and turn it into a symlinkJoin derivation.

if we take this route, it would also be nice to expose a synthetic package that combines the various tools into a single derivation: `kubebuilder-tools` (or `kubebuilder-assets`). we can try and make this explicitly identical to upstream, by only packaging the three binaries (etcd, kube-apiserver, and kubectl), or just fuse the three derivations, but this would make it much more ergonomic.

### Notify maintainers
kubebuilder: @cmars
kubernetes: @NixOS/kubernetes 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.79, NixOS, 23.05 (Stoat), 23.05.20221124.27ccd29`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(root): `""`
 - channels(Colin Arnott): `"nixos-22.05-22.05"`
 - channels(colin): `""`
 - nixpkgs: `/nix/store/dd636dqmf0s78wnv83rssk6qbj6jan1f-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/205741
