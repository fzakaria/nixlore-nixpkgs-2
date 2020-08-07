From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arrow-cpp: 0.17.1 -> 1.0.0
Date: Fri, 07 Aug 2020 19:28:18 +0000
Message-ID: <94849.rc467229664@nixpkgs.nixlore.dev>
In-Reply-To: <94849.rc467134812@nixpkgs.nixlore.dev>
References: <94849@nixpkgs.nixlore.dev> <94849.rc467134812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94849#discussion_r467229664
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/arrow-cpp/default.nix b/pkgs/development/libraries/arrow-cpp/default.nix
> @@ -32,28 +48,28 @@ in stdenv.mkDerivation rec {
>      sha256 = "1xl7z0vwbn5iycg7amka9jd6hxd8nmfk7nahi4p9w2bnw9f0wcrl";
>    };
>  
> +  ARROW_MIMALLOC_URL = fetchurl {

See https://arrow.apache.org/docs/cpp/api/memory.html?highlight=jemalloc#memory-pools.
jemalloc is still the default, but it is possible to use mimalloc as well. User code gets to choose.

mimalloc support is disabled by default, but enabling it doesn't hurt.
