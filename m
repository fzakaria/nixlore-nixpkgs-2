From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mimalloc: don't build shared libraries in static build
Date: Mon, 19 Feb 2024 12:34:32 +0000
Message-ID: <170042.rc1494484978@nixpkgs.nixlore.dev>
In-Reply-To: <170042.patch.d1e56f87c89b@nixpkgs.nixlore.dev>
References: <170042@nixpkgs.nixlore.dev> <170042.patch.d1e56f87c89b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170042#discussion_r1494484978
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mimalloc/default.nix b/pkgs/development/libraries/mimalloc/default.nix
> @@ -32,7 +33,10 @@ stdenv.mkDerivation rec {
>    '';
>  
>    nativeBuildInputs = [ cmake ninja ];
> -  cmakeFlags = [ "-DMI_INSTALL_TOPLEVEL=ON" ] ++ lib.optional secureBuild [ "-DMI_SECURE=ON" ];
> +
> +  cmakeFlags = [ "-DMI_INSTALL_TOPLEVEL=ON" "-DMI_OVERRIDE=${if overrideMalloc then "ON" else "OFF"}" ]
> +    ++ lib.optional secureBuild "-DMI_SECURE=ON"
> +    ++ lib.optionals stdenv.hostPlatform.isStatic [ "-DMI_BUILD_SHARED=OFF" "-DMI_BUILD_TESTS=OFF" ];

```suggestion
  cmakeFlags = [ 
    (lib.cmakeBool "MI_INSTALL_TOPLEVEL" true)
    (lib.cmakeBool "MI_OVERRIDE" overrideMalloc) 
    (lib.cmakeBool "MI_SECURE" secureBuild)
    (lib.cmakeBool "MI_BUILD_SHARED" stdenv.hostPlatform.isStatic)
    (lib.cmakeBool "MI_BUILD_TESTS" stdenv.hostPlatform.isStatic)
  ];
```
