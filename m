From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libdeltachat: init at 1.54.0
Date: Mon, 03 May 2021 19:13:20 +0000
Message-ID: <121151.rc625306154@nixpkgs.nixlore.dev>
In-Reply-To: <121151.rc625247843@nixpkgs.nixlore.dev>
References: <121151@nixpkgs.nixlore.dev> <121151.rc625247843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121151#discussion_r625306154
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libdeltachat/default.nix b/pkgs/development/libraries/libdeltachat/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +    sha256 = "02hvsfv1yar8bdpkfrfiiicq9qqnfhp46v6qqph9ar6khz3f1kim";
> +  };
> +
> +  cargoDeps = rustPlatform.fetchCargoTarball {
> +    inherit src;
> +    name = "${pname}-${version}";
> +    sha256 = "1p5yrhczp9nfijbvkmkmx1rabk5k3c1ni4k1vc0mw4jgl26lslcm";
> +  };

Cause I'm using CMake. Using `buildRustPackage` leads to an empty output though I guess I could do `make` and `make install` in `postBuild` and `installPhase`. I don't see any advantage of that though.
