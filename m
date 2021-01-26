From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rocm-comgr fails to build
Date: Tue, 26 Jan 2021 09:10:27 +0000
Message-ID: <110834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110834
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
`rocm-comgr` fails to build
this is a dependency of `rocm-opencl-icd`
this prevents building nixos with rocm openCL support

**To Reproduce**
Steps to reproduce the behavior:
1. `nix-build -I nixpkgs=https://nixos.org/channels/nixos-unstable.tar.gz '<nixpkgs>' -A rocm-comgr`

alternatively

1. add the following (from [the wiki](https://nixos.wiki/wiki/AMD_GPU)) to a nixos config and try to build nixos from `nixos-unstable` (this is my use case and may catch additional issues)
```
hardware.opengl.extraPackages = with pkgs; [
   rocm-opencl-icd
   rocm-opencl-runtime
];
```
**Expected behavior**
`rocm-comgr` to build, and nothing else to fail towards building my nixos

**Notify maintainers**
@danieldk (thanks for upstreaming `nixos-rocm` btw)

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.7, NixOS, 21.03.git.71703e28357 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `"nixos-21.03pre253635.2247d824fe0"`
 - channels(evils): `"nixos-21.03pre265961.891f607d530, nixos-stable-20.09.2674.a058d005b3c, nixpkgs-21.03pre265960.cc75b0e3b55"`
 - nixpkgs: `/home/evils/.nix-defexpr/channels/nixpkgs`
 ```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: rocm-comgr
# a list of nixos modules affected by the problem
module: hardware.opengl.extraPackages
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/110834
