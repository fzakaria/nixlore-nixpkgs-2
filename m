From: "fps" <fps@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: Xonotic fix 2
Date: Tue, 29 Dec 2020 07:26:27 +0000
Message-ID: <90282.rc549598265@nixpkgs.nixlore.dev>
In-Reply-To: <90282.rc549560576@nixpkgs.nixlore.dev>
References: <90282@nixpkgs.nixlore.dev> <90282.rc549560576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90282#discussion_r549598265
X-GitHub-Login: fps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/xonotic/default.nix b/pkgs/games/xonotic/default.nix
> @@ -73,7 +73,9 @@ let
>  
>      dontStrip = target != "release";
>  
> -    buildPhase = lib.optionalString withDedicated ''
> +    buildPhase = ''
> +      (cd ../d0_blind_id && ./configure --prefix="$out" && make -j $NIX_BUILD_CODE -l $NIX_BUILD_CORES)

Yeah, we could do that. I figured that there are no other known users of d0_blind_id besides xonotic so it wasn't worth the trouble of doing a separate derivation.
