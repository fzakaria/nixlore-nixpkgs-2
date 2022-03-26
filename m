From: "avh4" <avh4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pkgsCross.x86_64-darwin.hello fails with infinite recursion at stdenv/generic/make-derivation.nix
Date: Sat, 26 Mar 2022 01:59:03 +0000
Message-ID: <165804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/165804
X-GitHub-Login: avh4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`pkgsCross.x86_64-darwin.hello` fails to build due to some recursion seemingly with "name" and "stdenv".

### Steps To Reproduce
Steps to reproduce the behavior:
1. on current nixpkgs-unstable (`nix-instantiate --eval -E '(import <nixpkgs> {}).lib.version'` => "22.05pre363272.4d600814942")
2. `nix-build '<nixpkgs>' -A pkgsCross.x86_64-darwin.hello --show-trace`
3. it fails with this trace:
```
error: infinite recursion encountered

       at /nix/store/6bz7a206qrqd67blcvvl97v60b4f939m-nixpkgs/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:228:14:

          227|       args = attrs.args or ["-e" (attrs.builder or ./default-builder.sh)];
          228|       inherit stdenv;
             |              ^
          229|

       … while evaluating the attribute 'stdenv' of the derivation 'MacOS_SDK-x86_64-apple-darwin-10.12'

       at /nix/store/6bz7a206qrqd67blcvvl97v60b4f939m-nixpkgs/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:205:7:

          204|     // (lib.optionalAttrs (attrs ? name || (attrs ? pname && attrs ? version)) {
          205|       name =
             |       ^
          206|         let

       … while evaluating the attribute 'disallowedRequisites' of the derivation 'apple-framework-CoreFoundation-x86_64-apple-darwin'

       at /nix/store/6bz7a206qrqd67blcvvl97v60b4f939m-nixpkgs/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:205:7:

          204|     // (lib.optionalAttrs (attrs ? name || (attrs ? pname && attrs ? version)) {
          205|       name =
             |       ^
          206|         let

       … while evaluating the attribute 'defaultBuildInputs' of the derivation 'stdenv-linux'

       at /nix/store/6bz7a206qrqd67blcvvl97v60b4f939m-nixpkgs/nixpkgs/pkgs/stdenv/generic/default.nix:99:14:

           98|     // {
           99|       inherit name;
             |              ^
          100|

       … while evaluating the attribute 'stdenv' of the derivation 'hello-x86_64-apple-darwin-2.12'

       at /nix/store/6bz7a206qrqd67blcvvl97v60b4f939m-nixpkgs/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:205:7:

          204|     // (lib.optionalAttrs (attrs ? name || (attrs ? pname && attrs ? version)) {
          205|       name =
             |       ^
          206|         let
```
### Expected behavior
The build should succeed.

### Additional context

Other cross compilation targets:
- `nix-build '<nixpkgs>' -A pkgsCross.aarch64-multiplatform.hello`: succeeds
- `nix-build '<nixpkgs>' -A pkgsCross.aarch64-darwin.hello`: fails with a much longer trace (see https://github.com/NixOS/nixpkgs/issues/126829 ?)

### Notify maintainers
(Not sure who's relevant for this.)

### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.13.0-37-generic, Ubuntu, 21.10 (Impish Indri), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.7.0`
 - channels(user): `"nixgl, nixpkgs"`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/home/user/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/165804
