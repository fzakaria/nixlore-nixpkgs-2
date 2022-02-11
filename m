From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qFlipper: re-init at 0.8.2
Date: Fri, 11 Feb 2022 00:02:14 +0000
Message-ID: <159057.rc804253026@nixpkgs.nixlore.dev>
In-Reply-To: <159057.patch.23312fa24b56@nixpkgs.nixlore.dev>
References: <159057@nixpkgs.nixlore.dev> <159057.patch.23312fa24b56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159057#discussion_r804253026
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1043,7 +1043,9 @@ with pkgs;
>  
>    pferd = callPackage ../tools/misc/pferd {};
>  
> -  qflipper = callPackage ../tools/misc/qflipper { };
> +  qFlipper = libsForQt515.callPackage ../tools/misc/qflipper { };
> +
> +  qflipper = qFlipper;

IMO we should rename the package instead of adding an alias here, since non-capitalised names are the norm. Looks a bit better i think. 

Then you should also add the old name to `pkgs/top-level/aliases.nix`, that creates an alias for it as well which is meant to be deleted after a while.
