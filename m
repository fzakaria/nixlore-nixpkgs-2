From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] colobot: init at 0.1.12-alpha
Date: Sat, 07 Nov 2020 23:01:48 +0000
Message-ID: <103077.rc519230501@nixpkgs.nixlore.dev>
In-Reply-To: <103077.rc519189355@nixpkgs.nixlore.dev>
References: <103077@nixpkgs.nixlore.dev> <103077.rc519189355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103077#discussion_r519230501
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/colobot/data.nix b/pkgs/games/colobot/data.nix
> @@ -0,0 +1,39 @@
> [...]
> +  enableParallelBuilding = false;
> +  # Build procedure requires the data folder
> +  patchPhase = ''
> +    cp -r $src localSrc
> +    find -type d -exec chmod +w {} \;
> +    for po in localSrc/help/{bots,cbot,object,generic,programs}/po/* localSrc/levels/*{/*/*,}/po/*; do
> +      rm $po
> +      touch $po

If you want to clear the contents of the file it should be.
