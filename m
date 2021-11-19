From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mindustry: unbreak
Date: Fri, 19 Nov 2021 15:45:32 +0000
Message-ID: <146557.rc753309886@nixpkgs.nixlore.dev>
In-Reply-To: <146557.patch.4179df352ba3@nixpkgs.nixlore.dev>
References: <146557@nixpkgs.nixlore.dev> <146557.patch.4179df352ba3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146557#discussion_r753309886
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

We don't need any of the checking code if we use ``lib.getLib glew``.
