From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] *: riscv fixes/changes
Date: Fri, 04 Nov 2022 15:13:40 +0000
Message-ID: <168826.rc1014151361@nixpkgs.nixlore.dev>
In-Reply-To: <168826.rc1014141452@nixpkgs.nixlore.dev>
References: <168826@nixpkgs.nixlore.dev> <168826.rc1014141452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168826#discussion_r1014151361
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/nlohmann_json/default.nix b/pkgs/development/libraries/nlohmann_json/default.nix
> @@ -24,7 +24,8 @@ in stdenv.mkDerivation (finalAttrs: {
>    nativeBuildInputs = [ cmake ];
>  
>    cmakeFlags = [
> -    "-DBuildTests=${if finalAttrs.doCheck then "ON" else "OFF"}"
> +    "-DJSON_BuildTests=${if finalAttrs.doCheck then "ON" else "OFF"}"
> +    "-DJSON_FastTests=ON"

For ``JSON_FASTTESTS``: https://github.com/nlohmann/json/blob/dae54122684bbe256117b82992e95e7840720b75/tests/CMakeLists.txt#L4
Just skips some expensive and slow tests. I have no idea if they're valuable to us or not, but I doubt it.
For ``JSON_BUILDTESTS``: IIRC this is just the actually correct flag to build tests.
