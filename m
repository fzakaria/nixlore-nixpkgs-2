From: "nessdoor" <nessdoor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Download for oraclejdk8 fails
Date: Mon, 26 Sep 2022 15:41:28 +0000
Message-ID: <193053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/193053
X-GitHub-Login: nessdoor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. nix-build -A pkgs.oraclejdk8

### Build log
```
***
Unfortunately, we cannot download file jdk-8u281-linux-x64.tar.gz automatically.
Please go to http://www.oracle.com/technetwork/java/javase/downloads/jdk8-downloads-21>
using either
  nix-store --add-fixed sha256 jdk-8u281-linux-x64.tar.gz
or
  nix-prefetch-url --type sha256 file:///path/to/jdk-8u281-linux-x64.tar.gz

***
```

### Additional context
Discovered while trying to build the Processing derivation. It looks like the download URL for the Oracle JDK has been changed, breaking all packages relying on an upstream Oracle-branded JDK version 8.

### Notify maintainers
@lourkeur (last person who touched the relevant file)

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.60, NixOS, 22.05 (Quokka), 22.05.3242.72783a2d0db`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"home-manager-22.05.tar.gz, nixos-22.05, nixos-hardware"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/193053
