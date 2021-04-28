From: "benneti" <benneti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnome3.nautilus-python: no module named gi
Date: Wed, 28 Apr 2021 20:47:56 +0000
Message-ID: <121077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121077
X-GitHub-Login: benneti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Trying to run a nautilus-python extension (syncstate-Nextcloud.py) fails with
ImportError: could not import gobject (error was: ModuleNotFoundError("No module named 'gi'"))

**To Reproduce**
1. enable gnome3 and install nextcloud-client
2. start nautilus from terminal with `NAUTILUS_PYTHON_DEBUG=misc nautilus`
3. see something like 
```
nautilus_python_load_dir: entered dirname=/run/current-system/sw/share/nautilus-python/extensions
nautilus-python:g_module_open /nix/store/d44wd6n98f93hjr6q1d1phhh1hw7a17d-python3-3.8.8/lib/libpython3.8.so.1.0
nautilus-python:Py_Initialize
nautilus-python:PySys_SetArgv
nautilus-python:Sanitize the python search path
nautilus-python:init_pygobject
ImportError: could not import gobject (error was: ModuleNotFoundError("No module named 'gi'"))

(org.gnome.Nautilus:204242): Nautilus-Python-WARNING **: 22:41:35.311: pygobject initialization failed

(org.gnome.Nautilus:204242): Nautilus-Python-WARNING **: 22:41:35.311: nautilus_python_init_python failed

```

**Expected behavior**
python should find gi.


**Additional context**
 I think it is part of pygobject3 which is in buildInputs therefore I think it is a problem of a wrong NIX_PYTHONPATH

**Notify maintainers**
@NixOS/gnome 

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.11.14, NixOS, 21.05.20210424.93de027 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210326_dd77f71`
 - nixpkgs: `/nix/store/j9gg42hg61x936ah4a54sy9jrfb99irn-source`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: gnome3.nautilus-python
# a list of nixos modules affected by the problem
module: 
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/121077
