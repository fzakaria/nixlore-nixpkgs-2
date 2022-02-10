From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] http-parser: fix build on armv7l-linux
Date: Thu, 10 Feb 2022 03:03:40 +0000
Message-ID: <158419.rc803263930@nixpkgs.nixlore.dev>
In-Reply-To: <158419.rc803240166@nixpkgs.nixlore.dev>
References: <158419@nixpkgs.nixlore.dev> <158419.rc803240166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158419#discussion_r803263930
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/http-parser/default.nix b/pkgs/development/libraries/http-parser/default.nix
> @@ -12,7 +12,12 @@ stdenv.mkDerivation rec {
>    };
>  
>    NIX_CFLAGS_COMPILE = "-Wno-error";
> -  patches = [ ./build-shared.patch ];
> +  patches = [ ./build-shared.patch ] ++ lib.optionals stdenv.isAarch32

Resolved with 6b88484.
