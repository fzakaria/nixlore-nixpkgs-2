From: "spl3g" <spl3g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: options.json.drv (no mistune BaseRenderer)
Date: Fri, 22 Sep 2023 14:37:59 +0000
Message-ID: <256705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/256705
X-GitHub-Login: spl3g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build /nix/store/dgx10hxxl52w4iazy118n54idw2bjy2b-options.json.drv

### Build log
```
Traceback (most recent call last):
  File "/nix/store/4b5nzglksisqssvhh8xpq2fcv7n6xcc0-docbookify-options-json.py", line 66, in <module>
    class Renderer(mistune.renderers.BaseRenderer):
AttributeError: module 'mistune.renderers' has no attribute 'BaseRenderer'
```
### Additional context
I am using nixos-unstable. On nixos-23.05 everything builds without errors

### Metadata
```console
nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.53, NixOS, 23.05 (Stoat), 23.05.20230917.5d017a8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.5`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/i350z31lm6vgzmmy18bkfwcwwqag5hyw-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/256705
