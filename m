From: "rhogenson" <rhogenson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libnvidia-container-1.0.6.drv fails to build: missing rpcgen
Date: Sat, 24 Oct 2020 00:40:28 +0000
Message-ID: <101517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101517
X-GitHub-Login: rhogenson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When I tried to run a system upgrade, it failed to build libnvidia-container. Trying to build this derivation separately also fails. I guess a missing dependency.
```
$ nix build /nix/store/gw0dz18pykg8zimmr3hs856szh1xqc92-libnvidia-container-1.0.6.drv
builder for '/nix/store/gw0dz18pykg8zimmr3hs856szh1xqc92-libnvidia-container-1.0.6.drv' failed with exit code 2; last 10 log lines:
  patching file src/nvc_info.c
  patching file src/nvc_ldcache.c
  configuring
  no configure script, doing nothing
  building
  build flags: SHELL=/nix/store/k8p54jg8ipvnfz435mayf5bnqhw4qqap-bash-4.4-p23/bin/bash WITH_LIBELF=yes prefix=\$\(out\)
  rm -f /build/source/src/driver_rpc.h
  cd /build/source/src/ && rpcgen -h -C -M -N -o driver_rpc.h /build/source/src/driver_rpc.x
  /nix/store/k8p54jg8ipvnfz435mayf5bnqhw4qqap-bash-4.4-p23/bin/bash: rpcgen: command not found
  make: *** [Makefile:174: /build/source/src/driver_rpc.h] Error 127
[0 built (1 failed)]
error: build of '/nix/store/gw0dz18pykg8zimmr3hs856szh1xqc92-libnvidia-container-1.0.6.drv' failed
```
**To Reproduce**
Steps to reproduce the behavior:
1. nix build /nix/store/gw0dz18pykg8zimmr3hs856szh1xqc92-libnvidia-container-1.0.6.drv

**Expected behavior**
libnvidia-container should build without errors.

**Additional context**
Add any other context about the problem here.

**Notify maintainers**

**Metadata**
these paths will be fetched (0.05 MiB download, 0.28 MiB unpacked):
  /nix/store/hfvjs6abgzadrv9f387v1ip5mr206jh9-bash-interactive-4.4-p23-dev
copying path '/nix/store/hfvjs6abgzadrv9f387v1ip5mr206jh9-bash-interactive-4.4-p23-dev' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.70, NixOS, 21.03pre246543.24c9b05ac53 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - channels(root): `"nixos-21.03pre248170.007126eef72"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/101517
