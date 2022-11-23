From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] winbox: fix startup of the application
Date: Wed, 23 Nov 2022 17:07:50 +0000
Message-ID: <202518.rc1030699891@nixpkgs.nixlore.dev>
In-Reply-To: <202518.rc1030670430@nixpkgs.nixlore.dev>
References: <202518@nixpkgs.nixlore.dev> <202518.rc1030670430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202518#discussion_r1030699891
X-GitHub-Login: drupol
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

I just tested everything and it works. Where is the "wine64" string is generated ? Looks like black magic to me now :D
