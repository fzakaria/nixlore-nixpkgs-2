From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ryujinx: Add dependencies for the Avalonia UI
Date: Thu, 18 Aug 2022 19:36:27 +0000
Message-ID: <187070.rc949526126@nixpkgs.nixlore.dev>
In-Reply-To: <187070.rc949456833@nixpkgs.nixlore.dev>
References: <187070@nixpkgs.nixlore.dev> <187070.rc949456833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187070#discussion_r949526126
X-GitHub-Login: zhaofengli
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

Well, let's tack it back in #187150. Apparently SDL2 is used for input and is thus display protocol specific.
