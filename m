From: "sbruder" <sbruder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ryujinx: Add dependencies for the Avalonia UI
Date: Thu, 18 Aug 2022 19:32:09 +0000
Message-ID: <187070.rc949522925@nixpkgs.nixlore.dev>
In-Reply-To: <187070.rc949456833@nixpkgs.nixlore.dev>
References: <187070@nixpkgs.nixlore.dev> <187070.rc949456833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187070#discussion_r949522925
X-GitHub-Login: sbruder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/ryujinx/default.nix b/pkgs/applications/emulators/ryujinx/default.nix
> @@ -56,12 +64,27 @@ buildDotnetModule rec {
> [...]
>  
>    patches = [
>      ./appdir.patch # Ryujinx attempts to write to the nix store. This patch redirects it to "~/.config/Ryujinx" on Linux.
>    ];
>  
> +  makeWrapperArgs = [
> +    "--set GDK_BACKEND x11"
> +    "--set SDL_VIDEODRIVER x11"

For me, Ryujinx fails to start when `SDL_VIDEODRIVER` is set to `wayland` (from my environment):

```
00:00:00.874 |E| Application Initialize: SDL2 initlaization failed with error "wayland not available"
00:00:00.895 |E| Application : Unhandled exception caught: System.Exception: SDL2 initlaization failed with error "wayland not available"
   at Ryujinx.SDL2.Common.SDL2Driver.Initialize() in /build/source/Ryujinx.SDL2.Common/SDL2Driver.cs:line 69
   at Ryujinx.Input.SDL2.SDL2GamepadDriver..ctor() in /build/source/Ryujinx.Input.SDL2/SDL2GamepadDriver.cs:line 23
   at Ryujinx.Ui.MainWindow..ctor(Builder builder) in /build/source/Ryujinx/Ui/MainWindow.cs:line 287
   at Ryujinx.Ui.MainWindow..ctor() in /build/source/Ryujinx/Ui/MainWindow.cs:line 143
   at Ryujinx.Program.Main(String[] args) in /build/source/Ryujinx/Program.cs:line 195
```

That also seems to affect others, see https://github.com/Ryujinx/Ryujinx/pull/3516#issuecomment-1201020894.
