From: "hax404" <hax404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mariadb fails to start with kernel 5.16.8 and btrfs
Date: Thu, 17 Feb 2022 22:53:59 +0000
Message-ID: <160516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160516
X-GitHub-Login: hax404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
On NixOS 21.11 Mariadb is broken with underlying btrfs and kernel 5.16.8 (`boot.kernelPackages = pkgs.linuxPackages_latest;`).

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install new NixOS 21.11 on btrfs and with empty /var/lib/mysql
2. ```
   boot.kernelPackages = pkgs.linuxPackages_latest;
   services.mysql = {
     enable = true;
     package = pkgs.mariadb;
   };
   ```
3. `nixos-rebuild switch`
4. Start of mysql hangs and never comes up.

### Expected behavior
Mariadb starts normal.

### Screenshots
https://gist.github.com/hax404/0b4b285b16f7dcfc99db9eb18e8c7689

### Known Workarounds
 - Don't use linuxPackages_latest, instead use kernel 5.10
 - `services.mysql.settings.mysqld.innodb_use_native_aio = "OFF";`

### Additional context
Using git bisect, I found the commit https://github.com/NixOS/nixpkgs/commit/937cf30e7e7fff70b1ec6d1e8948d21aa8b24854 from PR https://github.com/NixOS/nixpkgs/pull/145117

Problems with newer kernels than 5.10 are known https://mariadb.com/kb/en/mariadb-1065-release-notes/#innodb

Also tested Mariadb 10.6.7 from PR https://github.com/NixOS/nixpkgs/pull/160384

### Notify maintainers

@thoughtpolice @ajs124

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.16.8, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(root): `"nixos-21.11.336020.2128d0aa28e"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/160516
