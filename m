From: "ludovicc" <ludovicc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: check-meta.nix fails on Darwin
Date: Fri, 19 Jun 2020 17:43:16 +0000
Message-ID: <91111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91111
X-GitHub-Login: ludovicc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

nox init fails with error assertion (stdenv).isLinux failed.

**To Reproduce**
Steps to reproduce the behavior:
1. Install package nox
2. Run `nox init`
**Expected behavior**
Sucessful completion of the command

**Additional context**
```
nox init
Warning: could not find a version indicator for /Users/lclaude/.nix-defexpr/channels_root
Refreshing cache
error: while evaluating 'assertValidity' at /nix/store/3gd43sghpavkyvclwm9mz5bp7qz48f52-nixpkgs-20.09pre229671.9d0c3ffe678/nixpkgs/pkgs/stdenv/generic/check-meta.nix:252:20, called from /nix/store/3gd43sghpavkyvclwm9mz5bp7qz48f52-nixpkgs-20.09pre229671.9d0c3ffe678/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:299:18:
while evaluating 'checkValidity' at /nix/store/3gd43sghpavkyvclwm9mz5bp7qz48f52-nixpkgs-20.09pre229671.9d0c3ffe678/nixpkgs/pkgs/stdenv/generic/check-meta.nix:233:19, called from /nix/store/3gd43sghpavkyvclwm9mz5bp7qz48f52-nixpkgs-20.09pre229671.9d0c3ffe678/nixpkgs/pkgs/stdenv/generic/check-meta.nix:253:18:
while evaluating anonymous function at /nix/store/3gd43sghpavkyvclwm9mz5bp7qz48f52-nixpkgs-20.09pre229671.9d0c3ffe678/nixpkgs/pkgs/stdenv/generic/check-meta.nix:41:56, called from /nix/store/3gd43sghpavkyvclwm9mz5bp7qz48f52-nixpkgs-20.09pre229671.9d0c3ffe678/nixpkgs/pkgs/stdenv/generic/check-meta.nix:236:13:
while evaluating 'toList' at /nix/store/3gd43sghpavkyvclwm9mz5bp7qz48f52-nixpkgs-20.09pre229671.9d0c3ffe678/nixpkgs/lib/lists.nix:283:12, called from /nix/store/3gd43sghpavkyvclwm9mz5bp7qz48f52-nixpkgs-20.09pre229671.9d0c3ffe678/nixpkgs/pkgs/stdenv/generic/check-meta.nix:42:71:
while evaluating the attribute 'meta.license' at /nix/store/3gd43sghpavkyvclwm9mz5bp7qz48f52-nixpkgs-20.09pre229671.9d0c3ffe678/nixpkgs/pkgs/os-specific/linux/bcc/default.nix:71:5:
while evaluating the attribute 'linux' at /nix/store/3gd43sghpavkyvclwm9mz5bp7qz48f52-nixpkgs-20.09pre229671.9d0c3ffe678/nixpkgs/pkgs/top-level/all-packages.nix:17169:3:
while evaluating the attribute 'kernel' at /nix/store/3gd43sghpavkyvclwm9mz5bp7qz48f52-nixpkgs-20.09pre229671.9d0c3ffe678/nixpkgs/pkgs/top-level/all-packages.nix:16991:12:
while evaluating the attribute 'linux_5_4' at /nix/store/3gd43sghpavkyvclwm9mz5bp7qz48f52-nixpkgs-20.09pre229671.9d0c3ffe678/nixpkgs/pkgs/top-level/all-packages.nix:16936:3:
while evaluating 'callPackageWith' at /nix/store/3gd43sghpavkyvclwm9mz5bp7qz48f52-nixpkgs-20.09pre229671.9d0c3ffe678/nixpkgs/lib/customisation.nix:117:35, called from /nix/store/3gd43sghpavkyvclwm9mz5bp7qz48f52-nixpkgs-20.09pre229671.9d0c3ffe678/nixpkgs/pkgs/top-level/all-packages.nix:16936:15:
while evaluating 'makeOverridable' at /nix/store/3gd43sghpavkyvclwm9mz5bp7qz48f52-nixpkgs-20.09pre229671.9d0c3ffe678/nixpkgs/lib/customisation.nix:67:24, called from /nix/store/3gd43sghpavkyvclwm9mz5bp7qz48f52-nixpkgs-20.09pre229671.9d0c3ffe678/nixpkgs/lib/customisation.nix:121:8:
while evaluating anonymous function at /nix/store/3gd43sghpavkyvclwm9mz5bp7qz48f52-nixpkgs-20.09pre229671.9d0c3ffe678/nixpkgs/pkgs/os-specific/linux/kernel/linux-5.4.nix:1:1, called from /nix/store/3gd43sghpavkyvclwm9mz5bp7qz48f52-nixpkgs-20.09pre229671.9d0c3ffe678/nixpkgs/lib/customisation.nix:69:16:
while evaluating 'buildLinux' at /nix/store/3gd43sghpavkyvclwm9mz5bp7qz48f52-nixpkgs-20.09pre229671.9d0c3ffe678/nixpkgs/pkgs/top-level/all-packages.nix:17286:16, called from /nix/store/3gd43sghpavkyvclwm9mz5bp7qz48f52-nixpkgs-20.09pre229671.9d0c3ffe678/nixpkgs/pkgs/os-specific/linux/kernel/linux-5.4.nix:5:1:
while evaluating 'callPackageWith' at /nix/store/3gd43sghpavkyvclwm9mz5bp7qz48f52-nixpkgs-20.09pre229671.9d0c3ffe678/nixpkgs/lib/customisation.nix:117:35, called from /nix/store/3gd43sghpavkyvclwm9mz5bp7qz48f52-nixpkgs-20.09pre229671.9d0c3ffe678/nixpkgs/pkgs/top-level/all-packages.nix:17286:23:
while evaluating 'makeOverridable' at /nix/store/3gd43sghpavkyvclwm9mz5bp7qz48f52-nixpkgs-20.09pre229671.9d0c3ffe678/nixpkgs/lib/customisation.nix:67:24, called from /nix/store/3gd43sghpavkyvclwm9mz5bp7qz48f52-nixpkgs-20.09pre229671.9d0c3ffe678/nixpkgs/lib/customisation.nix:121:8:
while evaluating anonymous function at /nix/store/3gd43sghpavkyvclwm9mz5bp7qz48f52-nixpkgs-20.09pre229671.9d0c3ffe678/nixpkgs/pkgs/os-specific/linux/kernel/generic.nix:1:1, called from /nix/store/3gd43sghpavkyvclwm9mz5bp7qz48f52-nixpkgs-20.09pre229671.9d0c3ffe678/nixpkgs/lib/customisation.nix:69:16:
assertion (stdenv).isLinux failed at /nix/store/3gd43sghpavkyvclwm9mz5bp7qz48f52-nixpkgs-20.09pre229671.9d0c3ffe678/nixpkgs/pkgs/os-specific/linux/kernel/generic.nix:56:1
Error: An error occured while running nix (displayed above). Maybe the nixpkgs eval is broken.

```
**Notify maintainers**

**Metadata**
```
 - system: `"x86_64-darwin"`
 - host os: `Darwin 19.5.0, macOS 10.15.5`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.6`
 - channels(lclaude): `"nixpkgs-20.09pre229671.9d0c3ffe678"`
 - nixpkgs: `/Users/lclaude/.nix-defexpr/channels/nixpkgs`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
  nox
# a list of nixos modules affected by the problem
module:
  stdenv/generic/check-meta.nix
  os-specific/linux/kernel/generic.nix
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/91111
