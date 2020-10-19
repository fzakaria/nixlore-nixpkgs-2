From: "jeff-hykin" <jeff-hykin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Json Query-All fails on MacOS
Date: Mon, 19 Oct 2020 20:35:49 +0000
Message-ID: <101094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101094
X-GitHub-Login: jeff-hykin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Running `nix-env -qa --json` fails on MacOS for at least some commits

**To Reproduce**

```
# this fails
nix-env -qa --json -f https://github.com/NixOS/nixpkgs-channels/archive/e005a487992c6ebf6f2ae2d22f1770f3ed2952cf.tar.gz > ~/testJson.json

# this succeeds (different hash)
nix-env -qa --json -f https://github.com/NixOS/nixpkgs-channels/archive/8414d8386b9a6b855b291fb3f01a4e3b04c08bbb.tar.gz > ~/testJson.json           
```
run `nix-env -qa --json`

**Expected behavior**
No error

**Screenshots**
![Screen Shot 2020-10-19 at 3 01 09 PM](https://user-images.githubusercontent.com/17692058/96505646-0cea5480-121c-11eb-9fc7-7bb6cfd77a9c.png)
```
error: while evaluating 'assertValidity' at /nix/store/01xs0fxs60lm7gwm83n0vkgbyv2ikf48-e005a487992c6ebf6f2ae2d22f1770f3ed2952cf.tar.gz/pkgs/stdenv/generic/check-meta.nix:247:20, called from /nix/store/01xs0fxs60lm7gwm83n0vkgbyv2ikf48-e005a487992c6ebf6f2ae2d22f1770f3ed2952cf.tar.gz/pkgs/stdenv/generic/make-derivation.nix:278:18:
while evaluating 'checkValidity' at /nix/store/01xs0fxs60lm7gwm83n0vkgbyv2ikf48-e005a487992c6ebf6f2ae2d22f1770f3ed2952cf.tar.gz/pkgs/stdenv/generic/check-meta.nix:228:19, called from /nix/store/01xs0fxs60lm7gwm83n0vkgbyv2ikf48-e005a487992c6ebf6f2ae2d22f1770f3ed2952cf.tar.gz/pkgs/stdenv/generic/check-meta.nix:248:18:
while evaluating anonymous function at /nix/store/01xs0fxs60lm7gwm83n0vkgbyv2ikf48-e005a487992c6ebf6f2ae2d22f1770f3ed2952cf.tar.gz/pkgs/stdenv/generic/check-meta.nix:41:56, called from /nix/store/01xs0fxs60lm7gwm83n0vkgbyv2ikf48-e005a487992c6ebf6f2ae2d22f1770f3ed2952cf.tar.gz/pkgs/stdenv/generic/check-meta.nix:231:13:
while evaluating 'toList' at /nix/store/01xs0fxs60lm7gwm83n0vkgbyv2ikf48-e005a487992c6ebf6f2ae2d22f1770f3ed2952cf.tar.gz/lib/lists.nix:283:12, called from /nix/store/01xs0fxs60lm7gwm83n0vkgbyv2ikf48-e005a487992c6ebf6f2ae2d22f1770f3ed2952cf.tar.gz/pkgs/stdenv/generic/check-meta.nix:42:71:
while evaluating the attribute 'meta.license' at /nix/store/01xs0fxs60lm7gwm83n0vkgbyv2ikf48-e005a487992c6ebf6f2ae2d22f1770f3ed2952cf.tar.gz/pkgs/os-specific/linux/bcc/default.nix:71:5:
while evaluating the attribute 'linux_4_4' at /nix/store/01xs0fxs60lm7gwm83n0vkgbyv2ikf48-e005a487992c6ebf6f2ae2d22f1770f3ed2952cf.tar.gz/pkgs/top-level/all-packages.nix:16727:3:
while evaluating 'callPackageWith' at /nix/store/01xs0fxs60lm7gwm83n0vkgbyv2ikf48-e005a487992c6ebf6f2ae2d22f1770f3ed2952cf.tar.gz/lib/customisation.nix:117:35, called from /nix/store/01xs0fxs60lm7gwm83n0vkgbyv2ikf48-e005a487992c6ebf6f2ae2d22f1770f3ed2952cf.tar.gz/pkgs/top-level/all-packages.nix:16727:15:
while evaluating 'makeOverridable' at /nix/store/01xs0fxs60lm7gwm83n0vkgbyv2ikf48-e005a487992c6ebf6f2ae2d22f1770f3ed2952cf.tar.gz/lib/customisation.nix:67:24, called from /nix/store/01xs0fxs60lm7gwm83n0vkgbyv2ikf48-e005a487992c6ebf6f2ae2d22f1770f3ed2952cf.tar.gz/lib/customisation.nix:121:8:
while evaluating anonymous function at /nix/store/01xs0fxs60lm7gwm83n0vkgbyv2ikf48-e005a487992c6ebf6f2ae2d22f1770f3ed2952cf.tar.gz/pkgs/os-specific/linux/kernel/linux-4.4.nix:1:1, called from /nix/store/01xs0fxs60lm7gwm83n0vkgbyv2ikf48-e005a487992c6ebf6f2ae2d22f1770f3ed2952cf.tar.gz/lib/customisation.nix:69:16:
while evaluating 'buildLinux' at /nix/store/01xs0fxs60lm7gwm83n0vkgbyv2ikf48-e005a487992c6ebf6f2ae2d22f1770f3ed2952cf.tar.gz/pkgs/top-level/all-packages.nix:17107:16, called from /nix/store/01xs0fxs60lm7gwm83n0vkgbyv2ikf48-e005a487992c6ebf6f2ae2d22f1770f3ed2952cf.tar.gz/pkgs/os-specific/linux/kernel/linux-4.4.nix:3:1:
while evaluating 'callPackageWith' at /nix/store/01xs0fxs60lm7gwm83n0vkgbyv2ikf48-e005a487992c6ebf6f2ae2d22f1770f3ed2952cf.tar.gz/lib/customisation.nix:117:35, called from /nix/store/01xs0fxs60lm7gwm83n0vkgbyv2ikf48-e005a487992c6ebf6f2ae2d22f1770f3ed2952cf.tar.gz/pkgs/top-level/all-packages.nix:17107:23:
while evaluating 'makeOverridable' at /nix/store/01xs0fxs60lm7gwm83n0vkgbyv2ikf48-e005a487992c6ebf6f2ae2d22f1770f3ed2952cf.tar.gz/lib/customisation.nix:67:24, called from /nix/store/01xs0fxs60lm7gwm83n0vkgbyv2ikf48-e005a487992c6ebf6f2ae2d22f1770f3ed2952cf.tar.gz/lib/customisation.nix:121:8:
while evaluating anonymous function at /nix/store/01xs0fxs60lm7gwm83n0vkgbyv2ikf48-e005a487992c6ebf6f2ae2d22f1770f3ed2952cf.tar.gz/pkgs/os-specific/linux/kernel/generic.nix:1:1, called from /nix/store/01xs0fxs60lm7gwm83n0vkgbyv2ikf48-e005a487992c6ebf6f2ae2d22f1770f3ed2952cf.tar.gz/lib/customisation.nix:69:16:
assertion (stdenv).isLinux failed at /nix/store/01xs0fxs60lm7gwm83n0vkgbyv2ikf48-e005a487992c6ebf6f2ae2d22f1770f3ed2952cf.tar.gz/pkgs/os-specific/linux/kernel/generic.nix:56:1
```

**Additional context**
- Adding the keep-going option `-k` doesn't help

**Notify maintainers**
@vcunat  I'm not sure who maintains `nix-env` 

**Metadata**
```
 - system: `"x86_64-darwin"`
 - host os: `Darwin 16.7.0, macOS 10.12.6`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.7`
 - channels(jeffhykin): `""`
 - channels(root): `"nixpkgs-21.03pre246624.cfed29bfcb2"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
     # unknown
# a list of nixos modules affected by the problem
module:
     # unknown
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/101094
