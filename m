From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] *: riscv fixes/changes
Date: Wed, 16 Nov 2022 01:16:38 +0000
Message-ID: <168826.rc1023407943@nixpkgs.nixlore.dev>
In-Reply-To: <168826.rc1014141452@nixpkgs.nixlore.dev>
References: <168826@nixpkgs.nixlore.dev> <168826.rc1014141452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168826#discussion_r1023407943
X-GitHub-Login: SuperSandro2000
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

> It'd be interesting to know what the speed increases are here

Fast tests take ~2 seconds, slow tests are ~120-190 sec plus building them. I would vote to always only run the fast tests.
