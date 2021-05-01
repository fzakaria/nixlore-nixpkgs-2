From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncurses: remove unnecessary patch
Date: Sat, 01 May 2021 19:00:16 +0000
Message-ID: <120760.rc624550832@nixpkgs.nixlore.dev>
In-Reply-To: <120760.rc624544769@nixpkgs.nixlore.dev>
References: <120760@nixpkgs.nixlore.dev> <120760.rc624544769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120760#discussion_r624550832
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ncurses/default.nix b/pkgs/development/libraries/ncurses/default.nix
> @@ -27,8 +27,6 @@ stdenv.mkDerivation rec {
>      sha256 = "15r2456g0mlq2q7gh2z52vl6zv6y0z8sdchrs80kg4idqd8sm8fd";
>    };
>  
> -  patches = lib.optional (!stdenv.cc.isClang) ./clang.patch;

Yeah this is what confused me as well, but I've traced back this line through every change to it and its introduction and this seems to be intentional. I also checked that compilation with gcc and this patch actually fails.
