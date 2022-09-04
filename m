From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_libspatialindex:_1.8.5_=E2=86=92_1.9.3?=
Date: Sun, 04 Sep 2022 09:56:19 +0000
Message-ID: <189409.rc962285011@nixpkgs.nixlore.dev>
In-Reply-To: <189409.rc962135429@nixpkgs.nixlore.dev>
References: <189409@nixpkgs.nixlore.dev> <189409.rc962135429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189409#discussion_r962285011
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libspatialindex/default.nix b/pkgs/development/libraries/libspatialindex/default.nix
> @@ -1,20 +1,26 @@
> [...]
> +    hash = "sha256-zsvS0IkCXyuNLCQpccKdAsFKoq0l+y66ifXlTHLNTkc=";
>    };
>  
> -  enableParallelBuilding = true;
> +  nativeBuildInputs = [ cmake ];
>  
> -  meta = {
> +  cmakeFlags = lib.optional doCheck "-DSIDX_BUILD_TESTS=ON";

It's moderately new but also under-advertized. It is documented though: https://nixos.org/manual/nixpkgs/unstable/#mkderivation-recursive-attributes
