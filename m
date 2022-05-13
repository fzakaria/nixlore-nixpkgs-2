From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scribus: Rename scribus{,Unstable} -> scribus{_1_4,}
Date: Fri, 13 May 2022 08:49:16 +0000
Message-ID: <172700.rc872150310@nixpkgs.nixlore.dev>
In-Reply-To: <172700.rc871840500@nixpkgs.nixlore.dev>
References: <172700@nixpkgs.nixlore.dev> <172700.rc871840500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172700#discussion_r872150310
X-GitHub-Login: turion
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

I'm of a mind to actually delete the older `scribus` versions completely. But that doesn't have to happen right now.

Would you put the alias in `pkgs/top-level/aliases.nix` or right here?
