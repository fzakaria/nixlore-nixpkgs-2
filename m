From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uchardet: disable check on i686
Date: Thu, 23 Sep 2021 22:50:48 +0000
Message-ID: <110737.rc715206767@nixpkgs.nixlore.dev>
In-Reply-To: <110737.rc563671735@nixpkgs.nixlore.dev>
References: <110737@nixpkgs.nixlore.dev> <110737.rc563671735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110737#discussion_r715206767
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libuchardet/default.nix b/pkgs/development/libraries/libuchardet/default.nix
> @@ -17,7 +17,7 @@ stdenv.mkDerivation rec {
>      "-DCMAKE_SKIP_BUILD_RPATH=OFF" # for tests
>    ];
>  
> -  doCheck = true;
> +  doCheck = !stdenv.isi686;

The bug is probably https://bugs.freedesktop.org/show_bug.cgi?id=101033. Tl;DR is that uchardet's test relies on sort order of floating point values. And the values are slightly different on i387 (pre-sse2) due to excessive precision.
