From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/nextcloud test fails on master
Date: Tue, 18 Jan 2022 18:52:31 +0000
Message-ID: <155509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155509
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The nixos test for nextcloud fails on master (release-21.11 is fine, though).

### Steps To Reproduce
Steps to reproduce the behavior:
1. `git checkout master`
2. `git pull`
3. `nix build -f nixos/tests/nextcloud/default.nix`

### Expected behavior
The test runs through.

### Screenshots
```
Failed assertions:
- The option definition `services.mysql.bind' in `<unknown-file>' no longer has any effect; please remove it.
Use services.mysql.settings.mysqld.bind-address instead.

- The option definition `services.mysql.extraOptions' in `<unknown-file>' no longer has any effect; please remove it.
Use services.mysql.settings.mysqld instead.

(use '--show-trace' to show detailed location information)
```
### Notify maintainers
@schneefux @bachp @globin @fpletz @ma27

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.13, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - nixpkgs: `/etc/src/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/155509
