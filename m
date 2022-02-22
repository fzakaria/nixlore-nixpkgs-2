From: "ipvych" <ipvych@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: calibre: Crash when using file picker with "No GSettings schemas are installed on the system"
Date: Tue, 22 Feb 2022 17:16:46 +0000
Message-ID: <161399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/161399
X-GitHub-Login: ipvych
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When using file picker in calibre e.g. on first launch after install that pops up file picker to select library path or by clicking "Add books" in menu calibre will crash with error
```console
(python:591390): GLib-GIO-ERROR **: 18:42:57.100: No GSettings schemas are installed on the system
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix-shell -p calibre --run calibre`
2. If not yet crashed - select "Add books" item in menu

### Expected behavior
Calibre should work without issues

### Additional context
From [this comment](https://github.com/NixOS/nixpkgs/issues/149812) i figured adding `wrapGAppsHook` to `nativeBuildInputs` solves problem, so running it like this works:
```console
nix-shell -p "(calibre.overrideAttrs (oldAttrs: {nativeBuildInputs = oldAttrs.nativeBuildInputs ++ [ wrapGAppsHook ];}))" --run calibre
```

### Notify maintainers
@pSub @AndersonTorres 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.16.3-zen1, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.6.1`
 - nixpkgs: `/nix/store/65cmw2ws80b61dyysmnqn8py9vgqdydn-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/161399
