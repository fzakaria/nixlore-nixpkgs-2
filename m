From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] threejs-sage: install in expected location
Date: Wed, 29 Sep 2021 13:15:22 +0000
Message-ID: <139758.rc718500330@nixpkgs.nixlore.dev>
In-Reply-To: <139758.rc717863618@nixpkgs.nixlore.dev>
References: <139758@nixpkgs.nixlore.dev> <139758.rc717863618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139758#discussion_r718500330
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/sage/threejs-sage.nix b/pkgs/applications/science/math/sage/threejs-sage.nix
> @@ -12,7 +12,8 @@ stdenv.mkDerivation rec {
>    };
>  
>    installPhase = ''
> -    mkdir -p $out/lib/node_modules/three
> -    cp -r build version $out/lib/node_modules/three
> +    mkdir -p "$out/lib/node_modules/three/"
> +    cp version "$out/lib/node_modules/three"
> +    cp -r build "$out/lib/node_modules/three/$(cat version)"

That's a good suggestion. Since this is already merged, I will do this change in the forthcoming Sage 9.5 PR.
