From: "lukego" <lukego@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Blender missing "requests" python library for add-ons
Date: Sat, 05 Sep 2020 18:26:20 +0000
Message-ID: <97250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97250
X-GitHub-Login: lukego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Blender is missing the Python `requests` library which is a dependency of at least one popular add-on

### Steps to reproduce

Open `Edit > Preferences > Add-ons` and select `3D View: BlenderKit Online Asset Library` and this Python backtrace is presented:
```
Traceback (most recent call last):
  File "/nix/store/v8ykwxys87dfh60s414ds70ckbgyl9yx-blender-2.83.1/share/blender/2.83/scripts/modules/addon_utils.py", line 351, in enable
    mod = __import__(module_name)
  File "/nix/store/v8ykwxys87dfh60s414ds70ckbgyl9yx-blender-2.83.1/share/blender/2.83/scripts/addons/blenderkit/__init__.py", line 51, in <module>
    from blenderkit import asset_inspector, search, download, upload, ratings, autothumb, ui, icons, bg_blender, paths, \
  File "/nix/store/v8ykwxys87dfh60s414ds70ckbgyl9yx-blender-2.83.1/share/blender/2.83/scripts/addons/blenderkit/search.py", line 33, in <module>
    from blenderkit import paths, utils, categories, ui, colors, bkit_oauth, version_checker, tasks_queue, rerequests
  File "/nix/store/v8ykwxys87dfh60s414ds70ckbgyl9yx-blender-2.83.1/share/blender/2.83/scripts/addons/blenderkit/categories.py", line 27, in <module>
    from blenderkit import paths, utils, tasks_queue, rerequests
  File "/nix/store/v8ykwxys87dfh60s414ds70ckbgyl9yx-blender-2.83.1/share/blender/2.83/scripts/addons/blenderkit/rerequests.py", line 28, in <module>
    from blenderkit import ui, utils, paths, tasks_queue, bkit_oauth
  File "/nix/store/v8ykwxys87dfh60s414ds70ckbgyl9yx-blender-2.83.1/share/blender/2.83/scripts/addons/blenderkit/ui.py", line 34, in <module>
    from blenderkit import paths, ratings, utils, search, upload, ui_bgl, download, bg_blender, colors, tasks_queue
  File "/nix/store/v8ykwxys87dfh60s414ds70ckbgyl9yx-blender-2.83.1/share/blender/2.83/scripts/addons/blenderkit/ratings.py", line 30, in <module>
    import requests, threading
ModuleNotFoundError: No module named 'requests'
```
## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 5.7.7, NixOS, 20.03.git.a41b1a288c7 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.6`
 - nixpkgs: `/home/luke/git/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/97250
