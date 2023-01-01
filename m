From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mkDerivation doesn't support dot directories as src/srcs/sources
Date: Sun, 01 Jan 2023 12:44:29 +0000
Message-ID: <208615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208615
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Trying to build a derivation in a dot directory e.g `.my-derivation/` fails at the unpack phase.

### Steps To Reproduce
```sh
mkdir -p /tmp/.my-derivation/bin
cd /tmp/.my-derivation
echo '
{ pkgs ?  (import <nixpkgs> {}), ...}:
pkgs.stdenv.mkDerivation {
  name = "my-derivation";
  dontInstall = true;  # Doesn't work without this and buildPhase either. Bug?
  buildPhase = "mkdir -p $out ; cp -r bin $out/bin ; ls -Rl $out";
  src = ./.;
}
' > default.nix
echo '#!/usr/bin/env bash
echo Hello there' > bin/hello.sh
chmod +x bin/hello.sh
nix-build
```
**output**
```
this derivation will be built:
  /nix/store/gmcc6fv72z5qgfwygwrc6s5nd5dwk32x-my-derivation.drv
building '/nix/store/gmcc6fv72z5qgfwygwrc6s5nd5dwk32x-my-derivation.drv'...
unpacking sources
unpacking source archive /nix/store/1xcgv5p3253w51kxdy0dh0vlb1130zlg-.my-derivation
unpacker appears to have produced no directories
error: builder for '/nix/store/gmcc6fv72z5qgfwygwrc6s5nd5dwk32x-my-derivation.drv' failed with exit code 1;
       last 3 log lines:
       > unpacking sources
       > unpacking source archive /nix/store/1xcgv5p3253w51kxdy0dh0vlb1130zlg-.my-derivation
       > unpacker appears to have produced no directories
       For full logs, run 'nix log /nix/store/gmcc6fv72z5qgfwygwrc6s5nd5dwk32x-my-derivation.drv'.
```
### Expected behavior

The package/derivation should be built like any other.

### Screenshots

-

### Additional context

-

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.85, NixOS, 22.11 (Raccoon), 22.11.1137.dac57a4eccf`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(root): `"nixos-22.11, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/208615
