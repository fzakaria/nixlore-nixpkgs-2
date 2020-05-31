From: "utdemir" <utdemir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: openssh is broken on pkgsMusl
Date: Sun, 31 May 2020 10:38:28 +0000
Message-ID: <89246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89246
X-GitHub-Login: utdemir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

After the PR https://github.com/NixOS/nixpkgs/pull/80196 is merged, as @dtzWill  
[mentioned on the same thread](https://github.com/NixOS/nixpkgs/pull/80196#issuecomment-590474909), `openssh` fails to evaluate on `pkgsMusl`.

This is quite annoying because `openssh` is a dependency of `fetchgit`, which makes a sizable chunk of `nixpkgs` fail to evaluate on `pkgsMusl`. I encountered this issue when trying to build `pkgsMusl.haskell.packages.ghc8101.cabal-install`.

**To Reproduce**
Steps to reproduce the behavior:
```
❯ nix-instantiate -E '(import ./. {}).pkgsMusl.openssh' --show-trace
error: while evaluating the attribute 'buildInputs' of the derivation 'openssh-8.2p1' at /home/utdemir/workspace/github.com/nixos/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:192:11:
while evaluating the attribute 'buildInputs' of the derivation 'libfido2-1.4.0' at /home/utdemir/workspace/github.com/nixos/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:192:11:
while evaluating the attribute 'buildInputs' of the derivation 'hidapi-0.9.0' at /home/utdemir/workspace/github.com/nixos/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:192:11:
while evaluating the attribute 'preFixup' of the derivation 'libusb-1.0.23' at /home/utdemir/workspace/github.com/nixos/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:192:11:
while evaluating 'optionalString' at /home/utdemir/workspace/github.com/nixos/nixpkgs/lib/strings.nix:180:5, called from /home/utdemir/workspace/github.com/nixos/nixpkgs/pkgs/development/libraries/libusb1/default.nix:36:14:
while evaluating the attribute 'buildInputs' of the derivation 'systemd-245.5' at /home/utdemir/workspace/github.com/nixos/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:192:11:
while evaluating the attribute 'buildInputs' of the derivation 'glib-2.64.1' at /home/utdemir/workspace/github.com/nixos/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:192:11:
while evaluating the attribute 'buildInputs' of the derivation 'libselinux-2.9' at /home/utdemir/workspace/github.com/nixos/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:192:11:
while evaluating the attribute 'buildInputs' of the derivation 'fts-netbsd-8.0' at /home/utdemir/workspace/github.com/nixos/nixpkgs/pkgs/os-specific/bsd/netbsd/default.nix:28:5:
while evaluating the attribute 'extraPaths' of the derivation 'compat-netbsd-8.0' at /home/utdemir/workspace/github.com/nixos/nixpkgs/pkgs/os-specific/bsd/netbsd/default.nix:28:5:
while evaluating the attribute 'nativeBuildInputs' of the derivation 'cvs-export' at /home/utdemir/workspace/github.com/nixos/nixpkgs/pkgs/build-support/fetchcvs/default.nix:11:3:
infinite recursion encountered, at undefined position
```

**Expected behavior**
`openssh`, therefore `fetchgit` to evaluate and run successfully on `pkgsMusl`.

cc @FRidh @dtzWill

---
GitHub: https://github.com/NixOS/nixpkgs/issues/89246
