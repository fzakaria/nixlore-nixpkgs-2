From: "fps" <fps@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: Xonotic fix 2
Date: Tue, 29 Dec 2020 07:34:16 +0000
Message-ID: <90282.rc549600015@nixpkgs.nixlore.dev>
In-Reply-To: <90282.rc549560245@nixpkgs.nixlore.dev>
References: <90282@nixpkgs.nixlore.dev> <90282.rc549560245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90282#discussion_r549600015
X-GitHub-Login: fps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/xonotic/default.nix b/pkgs/games/xonotic/default.nix
> @@ -98,32 +101,46 @@ let
> [...]
>      name = "xonotic-data-${version}";
>      url = "https://dl.xonotic.org/${name}.zip";
> -    sha256 = "1ygkh0v68y4sd1w5vpk8dgb65h5jm599hwszdfgjp3ax4d3ml81x";
> +    sha256 = "15caj11v9hhr7w55w3rs1rspblzr9lg1crqivbn9pyyq0rif8cpl";
>      extraPostFetch = ''
>        cd $out
> -      rm -rf $(ls | grep -v "^data$")
> +      rm -rf $(ls | grep -v "^data$\|^key_0.d0pk$")

I think that's the public key of the UID tracking infrastructure. This change does keep it from getting deleted in the data directory. IIRC this change was necessary for it to work. Possibly I'm conflating this with the required d0_blind_id building, since I was poking the thing from all directions back then in june ;)
