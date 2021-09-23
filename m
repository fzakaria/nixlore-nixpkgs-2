From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: luaPackages.lgi fails to find cairo
Date: Thu, 23 Sep 2021 13:03:31 +0000
Message-ID: <139159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139159
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
As briefly discussed [here](https://github.com/NixOS/nixpkgs/commit/a2fd477970f3cfb5c5c51bc527ce6ace47b1cfab#r56948876) `luaPackages.lgi` recently started to produced errors, as it is no longer able to find cairo. I'm trying to run [this application](https://github.com/pinpox/wallpaper-generator) with:
```
nix run "github:pinpox/wallpaper-generator -- harmonograph -o harmonograph.png
```
The application used to run fine, now I see this error:
```
(process:2196021): GLib-GObject-WARNING **: 14:46:54.687: cannot retrieve class for invalid (unclassed) type '<invalid>'

(process:2196021): GLib-GObject-WARNING **: 14:46:54.689: cannot retrieve class for invalid (unclassed) type '<invalid>'
/nix/store/j3v13kmaby3w18sb4g8xdz2qpmarvv66-lua-5.2.4/bin/lua: ...7prps7g8hidljnjl-lua-5.2.4-env/share/lua/5.2/lgi/ffi.lua:84: bad argument #1 to 'cast' (lgi.record expected, got nil)
stack traceback:
        [C]: in function 'cast'
        ...7prps7g8hidljnjl-lua-5.2.4-env/share/lua/5.2/lgi/ffi.lua:84: in function 'load_enum'
        ...ljnjl-lua-5.2.4-env/share/lua/5.2/lgi/override/cairo.lua:45: in main chunk
        [C]: in function 'require'
        ...g8hidljnjl-lua-5.2.4-env/share/lua/5.2/lgi/namespace.lua:183: in function <...g8hidljnjl-lua-5.2.4-env/share/lua/5.2/lgi/namespace.lua:155>
        (...tail calls...)
        ...wallpaper-generator-1.0/bin/.wallpaper-generator-wrapped:15: in main chunk
        [C]: in ?
```
I suspect this is issue happens since [this commit](https://github.com/NixOS/nixpkgs/commit/a2fd477970f3cfb5c5c51bc527ce6ace47b1cfab#diff-4a3312cc72a0a9ab688ae6d784dc3121e925682f2fdcdcd0790b4fef3c914ba7L119)

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix run ".#" -- harmonograph -o harmonograph.png`
2. ...
3. ...

### Expected behavior
Application should run and produce an image

### Additional context
Issue with more logs has been discussed [here](https://github.com/pinpox/wallpaper-generator/issues/6#issuecomment-925619786)

### Notify maintainers
@teto

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.62, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210908_3c56f62`
 - channels(root): `""`
 - channels(pinpox): `"home-manager"`
 - nixpkgs: `/nix/store/yfjhaanny02sk592mnw2ddr87qalki49-source`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
-  pkgs.luaPackages.lgi
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/139159
