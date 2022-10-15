From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] re2: switch to CMake
Date: Sat, 15 Oct 2022 15:00:01 +0000
Message-ID: <196123.rc996317238@nixpkgs.nixlore.dev>
In-Reply-To: <196123.patch.d4ca1b8a899d@nixpkgs.nixlore.dev>
References: <196123@nixpkgs.nixlore.dev> <196123.patch.d4ca1b8a899d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196123#discussion_r996317238
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/re2/default.nix b/pkgs/development/libraries/re2/default.nix
> @@ -21,48 +19,51 @@ stdenv.mkDerivation rec {
> [...]
> +  cmakeFlags = [
> +    "-DBUILD_SHARED_LIBS:BOOL=${if enableShared then "OFF" else "ON"}"
> +  ];
>  
> -  installTargets = lib.optionals stdenv.hostPlatform.isStatic [ "static-install" ];
> +  # This installs a pkg-config definition.
> +  postInstall = ''
> +    cd "$src"

If you change into a directory during any of the phases it's best to undo it when you can. `pushd`/`popd` is useful for this.
