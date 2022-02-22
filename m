From: "lobre" <lobre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unhandled exception in Pinta 2.0.2 at launch
Date: Tue, 22 Feb 2022 13:47:24 +0000
Message-ID: <161373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/161373
X-GitHub-Login: lobre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I am encountering the following error after launching Pinta 2.0.2.
```
Unhandled exception:
Icon 'tool-move' not present in theme Adwaita

GLib.GException: Icon 'tool-move' not present in theme Adwaita
   at Gtk.IconTheme.LoadIcon(String icon_name, Int32 size, IconLookupFlags flags)
   at Pinta.Core.GtkExtensions.LoadIcon(IconTheme theme, String icon_name, Int32 size) in /build/source/Pinta.Core/Extensions/GtkExtensions.cs:line 181
   at Pinta.Tools.MoveSelectedTool.get_DefaultCursor() in /build/source/Pinta.Tools/Tools/MoveSelectedTool.cs:line 47
   at Pinta.Core.BaseTool..ctor(IServiceManager services) in /build/source/Pinta.Core/Classes/BaseTool.cs:line 58
   at Pinta.Tools.BaseTransformTool..ctor(IServiceManager services) in /build/source/Pinta.Tools/Tools/BaseTransformTool.cs:line 47
   at Pinta.Tools.MoveSelectedTool..ctor(IServiceManager services) in /build/source/Pinta.Tools/Tools/MoveSelectedTool.cs:line 39
   at Pinta.Tools.CoreToolsExtension.Initialize() in /build/source/Pinta.Tools/CoreToolsExtension.cs:line 52
   at Pinta.MainWindow.OnActivated() in /build/source/Pinta/MainWindow.cs:line 103
   at GLib.Application.Activated_cb(IntPtr inst)
```
I thought initially that it was a problem in the Adwaita theme itself, but whatever the GTK theme I use, I always have the problem. I tried on two different machines and had the same problem with both.

- NixOS with unstable channel
- Ubuntu + Nix 2.5.1 with unstable channel

I did not have this problem in the last packaged version of Pinta. Maybe it is there since the 2.0.2 upgrade?

### Expected behavior

Pinta should launch without this error.

### Screenshots

![pinta_exception](https://user-images.githubusercontent.com/3764103/155144302-ab1e667e-c8b9-42bd-9977-258d013b8e9b.png)

### Notify maintainers

@thiagokokada

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
$ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/q124axggd6wl6fh9508sxgkknkifrl0z-nix-info
copying path '/nix/store/q124axggd6wl6fh9508sxgkknkifrl0z-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.0-100-generic, Ubuntu, 20.04.4 LTS (Focal Fossa)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.5.1`
 - channels(brevetl): `"home-manager, nixgl, nixpkgs-22.05pre355202.b66b39216b1"`
 - nixpkgs: `/home/<user>/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/161373
