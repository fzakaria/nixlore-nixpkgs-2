From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Python: Cannot import `tkinter`
Date: Wed, 21 Jun 2023 13:39:05 +0000
Message-ID: <238990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/238990
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug / Steps To Reproduce

This fails:
```
$ nix shell --impure --expr 'with builtins.getFlake "nixpkgs"; with legacyPackages.${builtins.currentSystem}; python3.withPackages(ps: [ps.tkinter])' --command python -c "import tkinter"
Traceback (most recent call last):
  File "<string>", line 1, in <module>
  File "/nix/store/5a457g4zr7q11b4mz0ifc9z88kwcp8g7-python3-3.10.12/lib/python3.10/tkinter/__init__.py", line 37, in <module>
    import _tkinter # If this fails your Python may not be configured for Tk
ModuleNotFoundError: No module named '_tkinter'
```
### Expected behavior

No failure.

### Additional context

Maybe https://github.com/NixOS/nixpkgs/pull/235268 is related. EDIT: On branch `release-23.05` it doesn't fail.

### Notify maintainers

Maybe @wegank or @FRidh can help.

### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.31, NixOS, 23.11 (Tapir), 23.11.20230618.e4bca8e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.1`
 - nixpkgs: `/nix/store/grai7z02irhi8yd6k9ccqslkbjddpld3-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/238990
