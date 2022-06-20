From: "jasom" <jasom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: etesync-dav fails to run with ModuleNotFoundError on 22.05 and unstable
Date: Mon, 20 Jun 2022 23:43:37 +0000
Message-ID: <178385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/178385
X-GitHub-Login: jasom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
etesync-dav fails to run with ModuleNotFoundError on 22.05 and unstable

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix-shell --pure -p etesync-dav --run etesync-dav`

### Expected behavior
I expect the etesync-dav service to run

### Screenshots
```
 $ nix-shell --pure -p etesync-dav --run etesync-dav
Traceback (most recent call last):
  File "/nix/store/056cblm38l6bvagz8v088qb9yxdmlq0x-etesync-dav-0.32.1/bin/.etesync-dav-wrapped", line 11, in <module>
    from etesync_dav.manage import Manager
  File "/nix/store/056cblm38l6bvagz8v088qb9yxdmlq0x-etesync-dav-0.32.1/lib/python3.9/site-packages/etesync_dav/manage.py", line 23, in <module>
    from .radicale.creds import Credentials
  File "/nix/store/056cblm38l6bvagz8v088qb9yxdmlq0x-etesync-dav-0.32.1/lib/python3.9/site-packages/etesync_dav/radicale/__init__.py", line 16, in <module>
    from . import web, storage, rights  # noqa: F401
  File "/nix/store/056cblm38l6bvagz8v088qb9yxdmlq0x-etesync-dav-0.32.1/lib/python3.9/site-packages/etesync_dav/radicale/web.py", line 15, in <module>
    import pkg_resources
ModuleNotFoundError: No module named 'pkg_resources'
```
### Additional context
This works on 21.11 but not 22.05 or nixos-unstable

### Notify maintainers
@Valodim

### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.46, NixOS, 22.05 (Quokka), 22.05.926.8b538fcb329`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(aidenn): `""`
 - channels(root): `"nixos-22.05.926.8b538fcb329, nixos-unstable-22.05pre358986.062a0c5437b"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/178385
