From: "lunik1" <lunik1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ModuleNotFoundError when running semanage from selinux-python
Date: Thu, 31 Aug 2023 18:39:53 +0000
Message-ID: <252620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/252620
X-GitHub-Login: lunik1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`semanage` from `selinux-python` fails to start with:
```
Traceback (most recent call last):
  File "/nix/store/bacdh74yaadq3far3s65376p60lwzk1z-selinux-python-3.3/bin/.semanage-wrapped", line 30, in <module>
    import seobject
  File "/nix/store/bacdh74yaadq3far3s65376p60lwzk1z-selinux-python-3.3/lib/python3.10/site-packages/seobject.py", line 31, in <module>
    from semanage import *
ModuleNotFoundError: No module named 'semanage'
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. install `selinux-python`
2. run `semanage`

### Expected behavior
`semanage` runs

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.42-hardened1, NixOS, 23.05 (Stoat), 23.05.20230813.9049721`
 - multi-user?: `yes`
 - sandbox: `relaxed`
 - version: `nix-env (Nix) 2.15.1`
 - channels(corin): `"nixos"`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/252620
