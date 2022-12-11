From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] root: 6.26.08 -> 6.26.10; add xrootd support and workaround
Date: Sun, 11 Dec 2022 10:42:33 +0000
Message-ID: <205394.rc1045210383@nixpkgs.nixlore.dev>
In-Reply-To: <205394.rc1045087212@nixpkgs.nixlore.dev>
References: <205394@nixpkgs.nixlore.dev> <205394.rc1045087212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205394#discussion_r1045210383
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/root/default.nix b/pkgs/applications/science/misc/root/default.nix
> @@ -114,8 +114,8 @@ stdenv.mkDerivation rec {
>      python.pkgs.numpy
>      tbb
>    ]
> -  ++ lib.optionals (!stdenv.isDarwin) [ libX11 libXpm libXft libXext libGLU libGL ]
> -  ++ lib.optionals (stdenv.isDarwin) [ Cocoa CoreSymbolication OpenGL ]
> +  ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [ libX11 libXpm libXft libXext libGLU libGL ]
> +  ++ lib.optionals (stdenv.hostPlatform.isDarwin) [ Cocoa CoreSymbolication OpenGL ]

> hostPlatform is the default lookup

Glad to know that. I'll drop that commit.
