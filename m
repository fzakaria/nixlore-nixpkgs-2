From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] threejs-sage: install in expected location
Date: Tue, 28 Sep 2021 15:10:00 +0000
Message-ID: <139758.rc717680144@nixpkgs.nixlore.dev>
In-Reply-To: <139758.patch.a5a7c33e7723@nixpkgs.nixlore.dev>
References: <139758@nixpkgs.nixlore.dev> <139758.patch.a5a7c33e7723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139758#discussion_r717680144
X-GitHub-Login: timokau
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
> +    mkdir -p $out/lib/node_modules/three/$(cat version)
> +    cp version $out/lib/node_modules/three
> +    cp -r build/* $out/lib/node_modules/three/$(cat version)

```suggestion
    mkdir -p "$out/lib/node_modules/three/$(cat version)"
    cp version "$out/lib/node_modules/three"
    cp -r build/* "$out/lib/node_modules/three/$(cat version)"
```

Just as a best practice when command substitution is involved. If you agree, you can either apply the change through github (I'll then squash & merge) or apply it locally. Whatever is easier for you.
