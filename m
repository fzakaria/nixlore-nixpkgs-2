From: "Cynerd" <Cynerd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: fix cross compilation for armv7l
Date: Thu, 11 Jul 2024 15:57:17 +0000
Message-ID: <220204.rc1674278275@nixpkgs.nixlore.dev>
In-Reply-To: <220204.rc1662675509@nixpkgs.nixlore.dev>
References: <220204@nixpkgs.nixlore.dev> <220204.rc1662675509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220204#discussion_r1674278275
X-GitHub-Login: Cynerd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/nodejs/nodejs.nix b/pkgs/development/web/nodejs/nodejs.nix
> @@ -60,8 +61,8 @@ let
>        NIX_CFLAGS_COMPILE = "-D__ENVIRONMENT_MAC_OS_X_VERSION_MIN_REQUIRED__=101300";
>      };
>  
> -    CC_host = "cc";
> -    CXX_host = "c++";
> +    CC_host = if isCrossBitness then "${stdenv.cc.targetPrefix}cc" else "cc";
> +    CXX_host = if isCrossBitness then "${stdenv.cc.targetPrefix}c++" else "c++";

It is now converted to build always with the patch and with wrapper.

I tested it on amd64 and cross build from amd64 to armv7.
