From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_libspatialindex:_1.8.5_=E2=86=92_1.9.3?=
Date: Sat, 03 Sep 2022 10:31:55 +0000
Message-ID: <189409.rc962135429@nixpkgs.nixlore.dev>
In-Reply-To: <189409.patch.2dd6b9423439@nixpkgs.nixlore.dev>
References: <189409@nixpkgs.nixlore.dev> <189409.patch.2dd6b9423439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189409#discussion_r962135429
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

FWIW, if you used the `finalAttrs` mechanism to reference `doCheck`, it would work as expected when someone does a `.overrideAttrs (_: {doCheck = false;})`
