From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pinta: 1.7.1 -> 2.0
Date: Mon, 03 Jan 2022 18:21:22 +0000
Message-ID: <153364.c1004271188@nixpkgs.nixlore.dev>
In-Reply-To: <153364@nixpkgs.nixlore.dev>
References: <153364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153364#issuecomment-1004271188
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW, I am having some issues while testing to use this package locally. When opening it I receive the following error:

```
Pinta: GLib.GException: Icon 'tool-move' not present in theme Arc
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

This is non-fatal though. Still find it strange that this results in an error instead of just showing nothing.

And after trying to open a file I get:

```
(Pinta:3132621): GLib-GIO-ERROR **: 15:18:51.003: No GSettings schemas are installed on the system
[3]    3132621 IOT instruction (core dumped)  ./result/bin/pinta
```

Now, I already had this second issue while trying to test some other packages on `master` branch since I use `release-21.11` before, so I think those two issues are related to this problem (this or something else is broken in my config). I would like other people to try this package to see if this is something that just happens on my machine or it is a mistake I did during packaging (i.e.: AFAIK the second issue should be fix with `wrapGAppsHook`.

CC @IvarWithoutBones since she is the creator of `buildDotnetModule`.
