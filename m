From: "tylerhou" <tylerhou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cross compiling Clang_12 for aarch64
Date: Wed, 06 Oct 2021 23:04:04 +0000
Message-ID: <140813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140813
X-GitHub-Login: tylerhou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Trying to cross compile clang_12 for aarch64 fails with the message
```
error: while evaluating the attribute 'depsTargetTargetPropagated' of the derivation 'clang-wrapper-12.0.1' at /nix/store/278hhh3sb9jc12x6f01c4f496ncyzklv-nixpkgs-21.11pre320922.ee084c02040/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:205:7:
while evaluating 'getOutput' at /nix/store/278hhh3sb9jc12x6f01c4f496ncyzklv-nixpkgs-21.11pre320922.ee084c02040/nixpkgs/lib/attrsets.nix:489:23, called from undefined position:
while evaluating anonymous function at /nix/store/278hhh3sb9jc12x6f01c4f496ncyzklv-nixpkgs-21.11pre320922.ee084c02040/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:173:13, called from undefined position:
attribute 'llvmPackages_12' missing, at /nix/store/278hhh3sb9jc12x6f01c4f496ncyzklv-nixpkgs-21.11pre320922.ee084c02040/nixpkgs/pkgs/top-level/all-packages.nix:12202:27
```
### Steps To Reproduce

Run `nix-build '<nixpkgs>' -A pkgsCross.aarch64-multiplatform.clang_12 --show-trace`, targeting stable (21.05) or unstable.

### Expected behavior

Nix should build/download a prebuilt version of Clang 12.

### Notify maintainers
@primeos

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10-amd64, Debian GNU/Linux, 11`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.15`
 - channels(tylerhou): `"nixos-unstable-21.11pre321003.14aef06d9b3, nixpkgs-21.11pre320922.ee084c02040, nixpkgs-21.05-21.05.3509.7daf35532d2"`
 - nixpkgs: `/home/tylerhou/.nix-defexpr/channels/nixpkgs`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/140813
