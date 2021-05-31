From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] CorsixTH
Date: Mon, 31 May 2021 00:48:01 +0000
Message-ID: <124286.rc642153800@nixpkgs.nixlore.dev>
In-Reply-To: <124286.patch.2b421c0921d9@nixpkgs.nixlore.dev>
References: <124286@nixpkgs.nixlore.dev> <124286.patch.2b421c0921d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124286#discussion_r642153800
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/corsix-th/corsix-th.nix b/pkgs/games/corsix-th/corsix-th.nix
> @@ -0,0 +1,80 @@
> [...]
> +        ++ optional enableUnitTests catch2
> +    ;
> +
> +    cmakeFlags = [
> +        "-DLUA_DIR=${lua.env.outPath}"
> +        "-DLUA_PACKAGES_DIR=${lua.packageDir}"
> +        "-DSDL_LIBRARY=${SDL2.outPath}/lib/libSDL2.so"
> +        "-DSDL_INCLUDE_DIR=${SDL2.dev.outPath}/include/SDL2"

```suggestion
        "-DLUA_DIR=${lua.env}"
        "-DLUA_PACKAGES_DIR=${lua.packageDir}"
        "-DSDL_LIBRARY=${SDL2}/lib/libSDL2.so"
        "-DSDL_INCLUDE_DIR=${SDL2.dev}/include/SDL2"
```
