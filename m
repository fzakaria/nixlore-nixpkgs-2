From: "dnaq" <dnaq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mongodb 4.2 does not start correctly (with unifi-controller)
Date: Sat, 01 Apr 2023 12:07:55 +0000
Message-ID: <224201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224201
X-GitHub-Login: dnaq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When trying to run the unifi controller on nixos-unstable mongo never starts up correctly, and the unifi controller logs are filled with messages about the database being down.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `services.unifi.enable = true;`
2. `services.unifi.unifiPackages = pkgs.unifi7;`

### Expected behavior
That the unifi controller starts up correctly.

### Temporary workaround
1. Use the mongodb-4_2 derivation from nixos-22.11
```
services.unifi.mongodbPackage = inputs.nixpkgs-22.legacyPackages.aarch64-linux.mongodb-4_2;
```

### Notify maintainers
@bluescreen303 @cstrahan @erictapen @pennae 

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-linux"`
 - host os: `Linux 6.1.21, NixOS, 23.05 (Stoat), 23.05.20230330.e3652e0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.14.1`
 - nixpkgs: `/nix/store/fb5ci6653i73gr10by36bxg2f5v69lwf-source`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/224201
