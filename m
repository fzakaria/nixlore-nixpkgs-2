From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] *: riscv fixes/changes
Date: Fri, 04 Nov 2022 15:07:34 +0000
Message-ID: <168826.rc1014141452@nixpkgs.nixlore.dev>
In-Reply-To: <168826.patch.182c974f574f@nixpkgs.nixlore.dev>
References: <168826@nixpkgs.nixlore.dev> <168826.patch.182c974f574f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168826#discussion_r1014141452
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

presumable this skips some slow tests? Are they valuable for us? I assume if we skip them for all platforms they are not super important.
