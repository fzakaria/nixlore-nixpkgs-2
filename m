From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mergeEqualOption: Add support for comparing packages
Date: Thu, 23 Mar 2023 16:13:52 +0000
Message-ID: <222753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/222753
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Hey, I get following error when using two modules, Nextcloud and Invoiceplane:
```
The option `services.mysql.package' is defined multiple times.
```Both services define `services.mysql.package = lib.mkDefault pkgs.mariadb;`. According to the Matrix chat `mergeEqualOption` doesnt check for equality in case of packages.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Enable to services which both use and setup a local mysql database while defining `services.mysql.package = lib.mkDefault pkgs.mariadb;`

### Expected behavior
Equal package options should be merged withouth throwing an error.

### Additional context

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.2.5, NixOS, 23.05 (Stoat), 23.05.20230312.5a1dc8a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"nixos-22.11"`
 - channels(onny): `"nixos-22.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/222753
