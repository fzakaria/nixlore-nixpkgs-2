From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scribus: Rename scribus{,Unstable} -> scribus{_1_4,}
Date: Thu, 12 May 2022 21:57:42 +0000
Message-ID: <172700.rc871840500@nixpkgs.nixlore.dev>
In-Reply-To: <172700.patch.28c820195511@nixpkgs.nixlore.dev>
References: <172700@nixpkgs.nixlore.dev> <172700.patch.28c820195511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172700#discussion_r871840500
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

Couldn't we then name this `scribus_1_5` directly and make `scribus` an alias to that? This way we won't need to shuffle everything around when 1.6 gets released.
