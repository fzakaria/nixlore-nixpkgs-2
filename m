From: "mogorman" <mogorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnome builtin screenshot tries to write a file with null filename
Date: Wed, 29 Jul 2020 04:15:14 +0000
Message-ID: <94130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94130
X-GitHub-Login: mogorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Hitting printscreen in gnome triggers gnome to take a screenshot and names it screenshot${timestamp}.png or something similar on most linux distros. in nixos unstable it does. nothing.
**To Reproduce**
install gnome3 on nixos unstable
hit print screen

**Expected behavior**
takes a screenshot and places it in the XDG pictures folder

**Additional context**
```
Jul 29 00:11:45 dent .gnome-shell-wr[10353]: JS ERROR: Error: Argument 'filename' (type filename) may not be null
                                             _resolveRelativeFilename/path<@resource:///org/gnome/shell/ui/screenshot.js:75:26
                                             _resolveRelativeFilename@resource:///org/gnome/shell/ui/screenshot.js:75:11
                                             _createStream@resource:///org/gnome/shell/ui/screenshot.js:104:9
                                             ScreenshotAsync@resource:///org/gnome/shell/ui/screenshot.js:222:35
                                             _handleMethodCall@resource:///org/gnome/gjs/modules/core/overrides/Gio.js:371:35
                                             _wrapJSObject/<@resource:///org/gnome/gjs/modules/core/overrides/Gio.js:404:34
```
**Notify maintainers**

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.7.10, NixOS, 20.09pre236091.28fce082c8c (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - channels(root): `"nixos-20.09pre236091.28fce082c8c, stable-20.03.2668.7c85b915892"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/94130
