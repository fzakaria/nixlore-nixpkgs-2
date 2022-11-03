From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] saga: 7.9.1 -> 8.4.0
Date: Thu, 03 Nov 2022 23:27:24 +0000
Message-ID: <198075.rc1013484172@nixpkgs.nixlore.dev>
In-Reply-To: <198075.rc1013475788@nixpkgs.nixlore.dev>
References: <198075@nixpkgs.nixlore.dev> <198075.rc1013475788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198075#discussion_r1013484172
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/gis/saga/default.nix b/pkgs/applications/gis/saga/default.nix
> @@ -77,9 +74,11 @@ mkDerivation rec {
> [...]
>  
> -  enableParallelBuilding = true;
> +  cmakeFlags = [
> +    "-DOpenMP_SUPPORT=${if stdenv.isDarwin then "OFF" else "ON"}"
> +  ];
>  
> -  CXXFLAGS = lib.optionalString stdenv.cc.isClang "-std=c++11 -Wno-narrowing";
> +  enableParallelBuilding = true;

Absolutely. Thanks!
