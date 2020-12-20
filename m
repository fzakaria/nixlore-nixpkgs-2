From: "Radvendii" <Radvendii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cross compiling nixos -> darwin gives infinite recursion error
Date: Sun, 20 Dec 2020 08:00:38 +0000
Message-ID: <107241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107241
X-GitHub-Login: Radvendii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When cross-compiling on nixos (build system) for darwin (host system), I get an infinite recursion error.

**To Reproduce**
Steps to reproduce the behavior:
`nix-build '<nixpkgs>' --arg crossSystem '{ config = "x86_64-darwin"; }' -A <package>`
where `<package>` can be `hello` or `stdenv` or pretty much anything I suspect.

**Expected behavior**
A package would be compiled that would run when transfered to a mac os x computer.

**Additional context**
When run with `--show-trace`, I get the following output:
```
error: while evaluating the attribute 'defaultNativeBuildInputs' of the derivation 'stdenv-linux' at /nix/store/763lmlm4i9n77kzlb8ihjkz8dkhypj22-nixos-21.03pre257780.e9158eca70a/nixos/pkgs/stdenv/generic/default.nix:88:14:
while evaluating the attribute 'depsTargetTargetPropagated' of the derivation 'x86_64-darwin-clang-wrapper-7.1.0' at /nix/store/763lmlm4i9n77kzlb8ihjkz8dkhypj22-nixos-21.03pre257780.e9158eca70a/nixos/pkgs/stdenv/generic/make-derivation.nix:192:11:
while evaluating the attribute 'buildInputs' of the derivation 'compiler-rt-7.1.0-x86_64-darwin' at /nix/store/763lmlm4i9n77kzlb8ihjkz8dkhypj22-nixos-21.03pre257780.e9158eca70a/nixos/pkgs/stdenv/generic/make-derivation.nix:198:11:
while evaluating the attribute 'stdenv' of the derivation 'libc++abi-7.1.0-x86_64-darwin' at /nix/store/763lmlm4i9n77kzlb8ihjkz8dkhypj22-nixos-21.03pre257780.e9158eca70a/nixos/pkgs/stdenv/generic/make-derivation.nix:198:11:
infinite recursion encountered, at undefined position

```
**Notify maintainers**
This isn't about any particular packages, it's about the cross-compilation system I suspect.

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.77, NixOS, 21.03pre252388.069f183f16c (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.8`
 - channels(root): `"nixos-21.03pre257780.e9158eca70a, nixos-hardware"`
 - channels(qolen): `"home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: crossSystem
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/107241
