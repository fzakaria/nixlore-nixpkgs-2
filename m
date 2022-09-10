From: "nektro" <nektro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python/pip: ModuleNotFoundError after doing user install
Date: Sat, 10 Sep 2022 08:04:36 +0000
Message-ID: <190644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/190644
X-GitHub-Login: nektro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix-shell -p python3 python3.pkgs.pip`
2. `pip install --user bikeshed`
3. `cd path/to/dev`
4. `bikeshed spec`
```
Traceback (most recent call last):
  File "/home/meghan/.local/bin/bikeshed", line 5, in <module>
    from bikeshed import main
ModuleNotFoundError: No module named 'bikeshed'
```
### Expected behavior
https://github.com/tabatkins/bikeshed to run properly

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.52, NixOS, 22.05 (Quokka), 22.05.1543.71d7a4c037d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/190644
