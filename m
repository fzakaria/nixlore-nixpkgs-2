From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mindustry: unbreak
Date: Fri, 19 Nov 2021 17:02:48 +0000
Message-ID: <146557.rc753370644@nixpkgs.nixlore.dev>
In-Reply-To: <146557.rc753309886@nixpkgs.nixlore.dev>
References: <146557@nixpkgs.nixlore.dev> <146557.rc753309886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146557#discussion_r753370644
X-GitHub-Login: Mindavi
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

Thanks, that should be a nicer solution.
