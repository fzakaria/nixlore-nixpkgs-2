From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kitty-themes: init at unstable-2022-01-01
Date: Tue, 04 Jan 2022 19:40:38 +0000
Message-ID: <153505.rc778341739@nixpkgs.nixlore.dev>
In-Reply-To: <153505.patch.aae194d8b236@nixpkgs.nixlore.dev>
References: <153505@nixpkgs.nixlore.dev> <153505.patch.aae194d8b236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153505#discussion_r778341739
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1102,6 +1102,8 @@ with pkgs;
>      inherit (darwin.apple_sdk.frameworks) Cocoa CoreGraphics Foundation IOKit Kernel OpenGL;
>    };
>  
> +  kitty-themes  = callPackage ../applications/terminal-emulators/kitty-themes  {};

I think `terminal-emulators` is not the right category here since this is not a terminal emulator but a collection of themes. `/pkgs/data/themes/` seems to also not fit because the `coding-conventions` document says to use that directory "If it’s a theme for a desktop environment, a  window manager or a display manager", which is not the case for kitty-themes. So maybe just put it in `/pkgs/misc/`?
