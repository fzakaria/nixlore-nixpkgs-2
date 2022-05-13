From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scribus: Rename scribus{,Unstable} -> scribus{_1_4,}
Date: Fri, 13 May 2022 11:52:50 +0000
Message-ID: <172700.rc872317617@nixpkgs.nixlore.dev>
In-Reply-To: <172700.rc871840500@nixpkgs.nixlore.dev>
References: <172700@nixpkgs.nixlore.dev> <172700.rc871840500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172700#discussion_r872317617
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -29420,11 +29420,11 @@ with pkgs;
> [...]
>  
> -  scribus = callPackage ../applications/office/scribus {
> +  scribus_1_4 = callPackage ../applications/office/scribus/1_4.nix {
>      inherit (gnome2) libart_lgpl;
>    };
>  
> -  scribusUnstable = libsForQt5.callPackage ../applications/office/scribus/unstable.nix { };
> +  scribus = libsForQt5.callPackage ../applications/office/scribus/default.nix { };

Considering that https://www.scribus.net/downloads/ still advertises 1.4 as the stable version I'd rather keep it as long as that doesn't change. I think we just can add `scribus = scribus_1_5;` here in that file.
Also it might make sense to mention the change in the release notes, so users that are depending on 1.4 get warned that they need to reference it explicitly. 1.4 and 1.5 have quite different user interfaces as far as I remember.
