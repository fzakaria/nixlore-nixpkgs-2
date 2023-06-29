From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ja2-stracciatella: 0.17.0 -> 0.19.1
Date: Thu, 29 Jun 2023 16:25:06 +0000
Message-ID: <189074.rc1246868196@nixpkgs.nixlore.dev>
In-Reply-To: <189074.patch.05c16704ee76@nixpkgs.nixlore.dev>
References: <189074@nixpkgs.nixlore.dev> <189074.patch.05c16704ee76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189074#discussion_r1246868196
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/ja2-stracciatella/default.nix b/pkgs/games/ja2-stracciatella/default.nix
> @@ -43,20 +76,24 @@ stdenv.mkDerivation {
> [...]
>  
>      # Patch dependencies that are usually loaded by url
> +    substituteInPlace dependencies/lib-miniaudio/getter/CMakeLists.txt.in \
> +      --replace ${urls.miniaudio} file://${miniaudio}
>      substituteInPlace dependencies/lib-string_theory/builder/CMakeLists.txt.in \
> -      --replace ${stringTheoryUrl} file://${stringTheory}
> -
> -    cmakeFlagsArray+=("-DLOCAL_RAPIDJSON_LIB=OFF" "-DLOCAL_GTEST_LIB=OFF" "-DEXTRA_DATA_DIR=$out/share/ja2")

Is this not needed anymore?
