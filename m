From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] http-parser: fix build on armv7l-linux
Date: Thu, 10 Feb 2022 04:39:57 +0000
Message-ID: <158419.rc803295430@nixpkgs.nixlore.dev>
In-Reply-To: <158419.rc803240166@nixpkgs.nixlore.dev>
References: <158419@nixpkgs.nixlore.dev> <158419.rc803240166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158419#discussion_r803295430
X-GitHub-Login: samueldr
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

I agree in principle, and prefer it to be done this way.

Using conditionals is usually done to "work around" needing to go through staging. This is why you'll see it around armv7l fixes, or other platform-specific which actually should just be applied outright.

This is why I didn't speak about it, it's sadly the "preferred" way to do things.

Though, with that said, one benefit there is to apply a patch unconditionally is that when it stops working, it stops working early.
