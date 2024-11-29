From: "xieve" <xieve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnomeExtensions.pop-shell can't pick "Active Hint Color"
Date: Fri, 29 Nov 2024 21:43:40 +0000
Message-ID: <256889.c2508685775@nixpkgs.nixlore.dev>
In-Reply-To: <256889@nixpkgs.nixlore.dev>
References: <256889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/256889#issuecomment-2508685775
X-GitHub-Login: xieve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm still experiencing this, although my error is different:
```
main.js[5382]: JS ERROR: Error: Requiring Gtk, version 3.0: Typelib file for namespace 'Gtk', version '3.0' not found
require@resource:///org/gnome/gjs/modules/esm/gi.js:16:28
@gi://Gtk:3:25
main.js[5382]: Module file:///run/current-system/sw/share/gnome-shell/extensions/pop-shell@system76.com/color_dialog/main.js threw an exception
```
The "floating window exceptions" dialog doesn't work for me, either, and fails with essentially the same error message.
Calling `gjs` directly does not solve anything (same error):
```
nix run nixpkgs#gjs -- -m /run/current-system/sw/share/gnome-shell/extensions/pop-shell@system76.com/color_dialog/main.js
```
I suppose this might be related: #40474, which I think would mean that the scripts need to be wrapped with `wrapGAppsHook`.

`nix-info` output
```console
> nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.4, NixOS, 25.05 (Warbler), 25.05.20241119.23e89b7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - nixpkgs: `/nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source`
 ```
