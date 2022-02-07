From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] http-parser: fix build on armv7l-linux
Date: Mon, 07 Feb 2022 02:54:01 +0000
Message-ID: <158419.rc800285627@nixpkgs.nixlore.dev>
In-Reply-To: <158419.rc800268311@nixpkgs.nixlore.dev>
References: <158419@nixpkgs.nixlore.dev> <158419.rc800268311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158419#discussion_r800285627
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/http-parser/default.nix b/pkgs/development/libraries/http-parser/default.nix
> @@ -12,7 +12,11 @@ stdenv.mkDerivation rec {
>    };
>  
>    NIX_CFLAGS_COMPILE = "-Wno-error";
> -  patches = [ ./build-shared.patch ];
> +  patches = [ ./build-shared.patch ] ++ lib.optionals stdenv.isAarch32
> +            [(fetchpatch {
> +              url = "https://github.com/nodejs/http-parser/commit/4f15b7d510dc7c6361a26a7c6d2f7c3a17f8d878.patch";

Change made with 906c544. Many thanks!
