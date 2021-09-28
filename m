From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] all-packages: expose wine64Packages
Date: Tue, 28 Sep 2021 09:37:18 +0000
Message-ID: <139656.rc717401869@nixpkgs.nixlore.dev>
In-Reply-To: <139656.rc717323567@nixpkgs.nixlore.dev>
References: <139656@nixpkgs.nixlore.dev> <139656.rc717323567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139656#discussion_r717401869
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/wine/base.nix b/pkgs/misc/emulators/wine/base.nix
> @@ -74,7 +74,7 @@ stdenv.mkDerivation ((lib.optionalAttrs (buildScript != null) {
>    ++ lib.optionals openclSupport [ pkgs.opencl-headers pkgs.ocl-icd ]
>    ++ lib.optionals xmlSupport    [ pkgs.libxml2 pkgs.libxslt ]
>    ++ lib.optionals tlsSupport    [ pkgs.openssl pkgs.gnutls ]
> -  ++ lib.optionals openglSupport [ pkgs.libGLU pkgs.libGL pkgs.mesa.osmesa pkgs.libdrm ]
> +  ++ lib.optionals (openglSupport && !stdenv.isDarwin) [ pkgs.libGLU pkgs.libGL pkgs.mesa.osmesa pkgs.libdrm ]

Won't produce a proper package list without this, see commit message.
