From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mindustry: unbreak
Date: Sat, 20 Nov 2021 00:56:37 +0000
Message-ID: <146557.rc753610365@nixpkgs.nixlore.dev>
In-Reply-To: <146557.rc753309886@nixpkgs.nixlore.dev>
References: <146557@nixpkgs.nixlore.dev> <146557.rc753309886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146557#discussion_r753610365
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/mindustry/default.nix b/pkgs/games/mindustry/default.nix
> @@ -155,11 +164,25 @@ stdenv.mkDerivation rec {
> [...]
> +      echo "libGLEW found"
> +    fi
> +    if ! test -f "$sdllib"; then
> +      echo "libSDL2 not found"
> +      exit 1
> +    else
> +      echo "libSDL2 found"
> +    fi

Why shouldn't the files exist? They are fundamental to the libraries. I doubt they get ever removed.
