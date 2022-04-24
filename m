From: "mikroskeem" <mikroskeem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mimalloc: don't build shared libraries in static build
Date: Sun, 24 Apr 2022 13:03:49 +0000
Message-ID: <170042.rc857123470@nixpkgs.nixlore.dev>
In-Reply-To: <170042.patch.d1e56f87c89b@nixpkgs.nixlore.dev>
References: <170042@nixpkgs.nixlore.dev> <170042.patch.d1e56f87c89b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170042#discussion_r857123470
X-GitHub-Login: mikroskeem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mimalloc/default.nix b/pkgs/development/libraries/mimalloc/default.nix
> @@ -32,7 +33,11 @@ stdenv.mkDerivation rec {
> [...]
>  
>    nativeBuildInputs = [ cmake ninja ];
> -  cmakeFlags = [ "-DMI_INSTALL_TOPLEVEL=ON" ] ++ lib.optional secureBuild [ "-DMI_SECURE=ON" ];
> +
> +  cmakeFlags = [ "-DMI_INSTALL_TOPLEVEL=ON" ]
> +    ++ lib.optional secureBuild "-DMI_SECURE=ON"
> +    ++ lib.optional (overrideMalloc != null) "-DMI_OVERRIDE=${if overrideMalloc then "ON" else "OFF"}"
> +    ++ lib.optionals stdenv.hostPlatform.isStatic [ "-DMI_BUILD_SHARED=OFF" "-DMI_BUILD_TESTS=OFF" ];

```suggestion
  cmakeFlags = [ "-DMI_INSTALL_TOPLEVEL=ON" "-DMI_OVERRIDE=${if overrideMalloc then "ON" else "OFF"}" ]
    ++ lib.optional secureBuild "-DMI_SECURE=ON"
    ++ lib.optionals stdenv.hostPlatform.isStatic [ "-DMI_BUILD_SHARED=OFF" "-DMI_BUILD_TESTS=OFF" ];
```

> instead of the null approach which falls back to whatever the upstream mimalloc does at any point in time.

I believe we'd like to be explicit with this in that case.
