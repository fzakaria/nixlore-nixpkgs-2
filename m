From: "yrd" <yrd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] winbox: fix startup of the application
Date: Wed, 23 Nov 2022 17:13:32 +0000
Message-ID: <202518.rc1030705015@nixpkgs.nixlore.dev>
In-Reply-To: <202518.rc1030670430@nixpkgs.nixlore.dev>
References: <202518@nixpkgs.nixlore.dev> <202518.rc1030670430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202518#discussion_r1030705015
X-GitHub-Login: yrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/winbox/default.nix b/pkgs/tools/admin/winbox/default.nix
> @@ -36,7 +39,7 @@ let
>        ${wine}/bin/wineboot -u
>      fi
>  
> -    ${wine}/bin/wine ${executable} "$@"
> +    ${wine}/bin/${wineExecutable} ${executable} "$@"

It's from here:
https://github.com/NixOS/nixpkgs/blob/58930f0b7f3171d398fbc7b297ff0a8eb18de537/pkgs/applications/emulators/wine/base.nix#L201
Which is populated in here for wine64:
https://github.com/NixOS/nixpkgs/blob/58930f0b7f3171d398fbc7b297ff0a8eb18de537/pkgs/applications/emulators/wine/packages.nix#L44
The default being here again:
https://github.com/NixOS/nixpkgs/blob/58930f0b7f3171d398fbc7b297ff0a8eb18de537/pkgs/applications/emulators/wine/base.nix#L9
