From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scribus: Rename scribus{,Unstable} -> scribus{_1_4,}
Date: Thu, 26 May 2022 16:20:16 +0000
Message-ID: <172700.rc882850506@nixpkgs.nixlore.dev>
In-Reply-To: <172700.rc871840500@nixpkgs.nixlore.dev>
References: <172700@nixpkgs.nixlore.dev> <172700.rc871840500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172700#discussion_r882850506
X-GitHub-Login: ajs124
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

scribus 1.4 depends on python2 and qt4, which have both been unsupported for years. I'm in favor of getting rid of it, even if the download page says that this is the stable version.
