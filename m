From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Multiple python-based applications broke on nixos-unstable within the past two weeks.
Date: Wed, 13 Apr 2022 15:44:23 +0000
Message-ID: <168504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/168504
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
At least tauon and whipper stopped working sometime in the past two weeks due to not finding some dependencies at runtime. The packages themselves did not get updated in that time.

### Steps To Reproduce
Steps to reproduce the behavior:
1. install whipper
2. try running it

### Expected behavior
Whipper prints its help text

### Actual behavior
```
Traceback (most recent call last):
  File "/nix/store/msx7lpfscdnvkh3zccwz4wcdhn0g36dh-whipper-0.10.0/bin/.whipper-wrapped", line 6, in <module>
    from whipper.command.main import main
  File "/nix/store/msx7lpfscdnvkh3zccwz4wcdhn0g36dh-whipper-0.10.0/lib/python3.9/site-packages/whipper/__init__.py", line 5, in <module>
    from pkg_resources import (get_distribution,
ModuleNotFoundError: No module named 'pkg_resources'
```
### Notify maintainers
@emilazy
@FRidh

### Metadata
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.17.2, NixOS, 22.05 (Quokka), 22.05pre368735.33772708c6d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.7.0`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/168504
