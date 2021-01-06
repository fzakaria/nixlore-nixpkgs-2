From: "sirn" <sirn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nomad cannot be installed on darwin
Date: Wed, 06 Jan 2021 19:02:51 +0000
Message-ID: <108603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108603
X-GitHub-Login: sirn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
nomad cannot currently be installed on darwin on nixpkgs-unstable

**To Reproduce**
Steps to reproduce the behavior:
1. Run nixpkgs on darwin
2. Run `nix-env -i nomad`

**Expected behavior**
Nomad is installed

**Screenshots**
```shellsession
$ nix-env -i nomad --show-trace
installing 'nomad-1.0.1'
error: while evaluating the attribute 'postFixup' of the derivation 'nomad-1.0.1' at /nix/store/ld1hpbklfi3xkxprgg38m4j9f24vfxl0-nixpkgs-21.03pre261611.a3ab47ec906/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:192:11:
while evaluating 'optionalString' at /nix/store/ld1hpbklfi3xkxprgg38m4j9f24vfxl0-nixpkgs-21.03pre261611.a3ab47ec906/nixpkgs/lib/strings.nix:202:5, called from /nix/store/ld1hpbklfi3xkxprgg38m4j9f24vfxl0-nixpkgs-21.03pre261611.a3ab47ec906/nixpkgs/pkgs/applications/networking/cluster/nomad/generic.nix:45:15:
while evaluating the attribute 'nvidia_x11' at /nix/store/ld1hpbklfi3xkxprgg38m4j9f24vfxl0-nixpkgs-21.03pre261611.a3ab47ec906/nixpkgs/pkgs/top-level/all-packages.nix:18777:5:
while evaluating the attribute 'stable' at /nix/store/ld1hpbklfi3xkxprgg38m4j9f24vfxl0-nixpkgs-21.03pre261611.a3ab47ec906/nixpkgs/pkgs/os-specific/linux/nvidia-x11/default.nix:23:3:
while evaluating the attribute 'linux_5_4' at /nix/store/ld1hpbklfi3xkxprgg38m4j9f24vfxl0-nixpkgs-21.03pre261611.a3ab47ec906/nixpkgs/pkgs/top-level/all-packages.nix:18593:3:
while evaluating 'callPackageWith' at /nix/store/ld1hpbklfi3xkxprgg38m4j9f24vfxl0-nixpkgs-21.03pre261611.a3ab47ec906/nixpkgs/lib/customisation.nix:117:35, called from /nix/store/ld1hpbklfi3xkxprgg38m4j9f24vfxl0-nixpkgs-21.03pre261611.a3ab47ec906/nixpkgs/pkgs/top-level/all-packages.nix:18593:15:
while evaluating 'makeOverridable' at /nix/store/ld1hpbklfi3xkxprgg38m4j9f24vfxl0-nixpkgs-21.03pre261611.a3ab47ec906/nixpkgs/lib/customisation.nix:67:24, called from /nix/store/ld1hpbklfi3xkxprgg38m4j9f24vfxl0-nixpkgs-21.03pre261611.a3ab47ec906/nixpkgs/lib/customisation.nix:121:8:
while evaluating anonymous function at /nix/store/ld1hpbklfi3xkxprgg38m4j9f24vfxl0-nixpkgs-21.03pre261611.a3ab47ec906/nixpkgs/pkgs/os-specific/linux/kernel/linux-5.4.nix:1:1, called from /nix/store/ld1hpbklfi3xkxprgg38m4j9f24vfxl0-nixpkgs-21.03pre261611.a3ab47ec906/nixpkgs/lib/customisation.nix:69:16:
while evaluating 'buildLinux' at /nix/store/ld1hpbklfi3xkxprgg38m4j9f24vfxl0-nixpkgs-21.03pre261611.a3ab47ec906/nixpkgs/pkgs/top-level/all-packages.nix:19023:16, called from /nix/store/ld1hpbklfi3xkxprgg38m4j9f24vfxl0-nixpkgs-21.03pre261611.a3ab47ec906/nixpkgs/pkgs/os-specific/linux/kernel/linux-5.4.nix:5:1:
while evaluating 'callPackageWith' at /nix/store/ld1hpbklfi3xkxprgg38m4j9f24vfxl0-nixpkgs-21.03pre261611.a3ab47ec906/nixpkgs/lib/customisation.nix:117:35, called from /nix/store/ld1hpbklfi3xkxprgg38m4j9f24vfxl0-nixpkgs-21.03pre261611.a3ab47ec906/nixpkgs/pkgs/top-level/all-packages.nix:19023:23:
while evaluating 'makeOverridable' at /nix/store/ld1hpbklfi3xkxprgg38m4j9f24vfxl0-nixpkgs-21.03pre261611.a3ab47ec906/nixpkgs/lib/customisation.nix:67:24, called from /nix/store/ld1hpbklfi3xkxprgg38m4j9f24vfxl0-nixpkgs-21.03pre261611.a3ab47ec906/nixpkgs/lib/customisation.nix:121:8:
while evaluating anonymous function at /nix/store/ld1hpbklfi3xkxprgg38m4j9f24vfxl0-nixpkgs-21.03pre261611.a3ab47ec906/nixpkgs/pkgs/os-specific/linux/kernel/generic.nix:1:1, called from /nix/store/ld1hpbklfi3xkxprgg38m4j9f24vfxl0-nixpkgs-21.03pre261611.a3ab47ec906/nixpkgs/lib/customisation.nix:69:16:
assertion (stdenv).isLinux failed at /nix/store/ld1hpbklfi3xkxprgg38m4j9f24vfxl0-nixpkgs-21.03pre261611.a3ab47ec906/nixpkgs/pkgs/os-specific/linux/kernel/generic.nix:66:1
```
**Notify maintainers**

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
 - system: `"x86_64-darwin"`
 - host os: `Darwin 20.2.0, macOS 10.16`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `"nixpkgs-21.03pre260775.2080afd0399"`
 - channels(sirn): `"nixpkgs-21.03pre261611.a3ab47ec906"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: nomad
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/108603
