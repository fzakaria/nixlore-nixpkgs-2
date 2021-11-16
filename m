From: "psydvl" <psydvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnome.gedit: Error loading plugin 'externaltools'
Date: Tue, 16 Nov 2021 12:43:27 +0000
Message-ID: <146239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146239
X-GitHub-Login: psydvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`gedit`'s plugin "External tools" cannot be activated

### Steps To Reproduce
1. Open `gedit` preferences (☰ → Preferences)
2. On plugins tab, activate "External tools"

### Expected behavior
"External tools" plugin activated

### Screenshots
![image](https://user-images.githubusercontent.com/43755002/141985322-62145dd0-165b-439b-af81-4ac9f719a81e.png)

### Additional context
1. At least required `python38Packages.pygobject3`

without `python38Packages.pygobject3`
```console
$ gedit

** (gedit:12595): WARNING **: 15:24:05.707: Error initializing Python Plugin Loader: PyGObject initialization failed
ImportError: could not import gobject (error was: ModuleNotFoundError("No module named 'gi'"))

** (gedit:12595): WARNING **: 15:24:05.707: Please check the installation of all the Python related packages required by libpeas and try again

(gedit:12595): libpeas-WARNING **: 15:24:05.707: Loader 'python3' is not a valid PeasPluginLoader instance
```
with `python38Packages.pygobject3`
```console
$ nix-shell -p python38Packages.pygobject3 --run gedit

** (gedit:12567): WARNING **: 15:22:12.313: Failed to load shared library '/nix/store/msn3v1kmihvii0jfxcjzm6z5a1dgwn9s-gedit-40.1/lib/libgedit-40.0.so' referenced by the typelib: /nix/store/msn3v1kmihvii0jfxcjzm6z5a1dgwn9s-gedit-40.1/lib/libgedit-40.0.so: cannot open shared object file: No such file or directory

** (gedit:12567): WARNING **: 15:22:12.314: Error importing plugin 'externaltools':
Traceback (most recent call last):
  File "/nix/store/32q6ryrb860sksdi1al5djg3pgcpq92l-python3-3.8.11/lib/python3.8/importlib/__init__.py", line 127, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
  File "<frozen importlib._bootstrap>", line 1014, in _gcd_import
  File "<frozen importlib._bootstrap>", line 991, in _find_and_load
  File "<frozen importlib._bootstrap>", line 975, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 671, in _load_unlocked
  File "<frozen importlib._bootstrap_external>", line 843, in exec_module
  File "<frozen importlib._bootstrap>", line 219, in _call_with_frames_removed
  File "/nix/store/msn3v1kmihvii0jfxcjzm6z5a1dgwn9s-gedit-40.1/lib/gedit/plugins/externaltools/__init__.py", line 23, in <module>
    from .appactivatable import AppActivatable
  File "/nix/store/msn3v1kmihvii0jfxcjzm6z5a1dgwn9s-gedit-40.1/lib/gedit/plugins/externaltools/appactivatable.py", line 78, in <module>
    class AppActivatable(GObject.Object, Gedit.AppActivatable):
  File "/nix/store/v8yqq0yc2prapdnn23cw4kzsxr1rfvn8-python3.8-pygobject-3.40.1/lib/python3.8/site-packages/gi/module.py", line 207, in __getattr__
    wrapper = metaclass(name, bases, dict_)
  File "/nix/store/v8yqq0yc2prapdnn23cw4kzsxr1rfvn8-python3.8-pygobject-3.40.1/lib/python3.8/site-packages/gi/types.py", line 247, in __init__
    register_interface_info(cls.__info__.get_g_type())
TypeError: must be an interface

(gedit:12567): libpeas-WARNING **: 15:22:12.315: Error loading plugin 'externaltools'
```
2. Also, app seems trying to call `/nix/store/msn3v1kmihvii0jfxcjzm6z5a1dgwn9s-gedit-40.1/lib/libgedit-40.0.so` instead of `/nix/store/msn3v1kmihvii0jfxcjzm6z5a1dgwn9s-gedit-40.1/lib/gedit/libgedit-40.0.so` but I don't know how to fix it
> `lib/libgedit-40.0.so` instead of
> `lib/gedit/libgedit-40.0.so`

### Notify maintainers
@hedning @jtojnar @dasj19 @maxeaubrey

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.13.13-zen1, NixOS, 21.05.4114.195d5816cdd (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(root): `"nixos-21.05.4114.195d5816cdd, nixos-unstable-21.11pre330462.2fa862644fc"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: gnome.gedit
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/146239
