From: "timor" <timor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pkgs/development: deprecate phases
Date: Wed, 04 Aug 2021 08:43:26 +0000
Message-ID: <132449.rc682414292@nixpkgs.nixlore.dev>
In-Reply-To: <132449.patch.afe3fa49f958@nixpkgs.nixlore.dev>
References: <132449@nixpkgs.nixlore.dev> <132449.patch.afe3fa49f958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132449#discussion_r682414292
X-GitHub-Login: timor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/hunspell/dictionaries.nix b/pkgs/development/libraries/hunspell/dictionaries.nix
> @@ -242,7 +236,6 @@ let
>  
>        buildInputs = [ ispell perl hunspell ];
>  
> -      phases = ["unpackPhase" "installPhase"];

Haven't tested it yet, but there is a Makefile in the sources, so now `buildPhase` would be run again, probably with unintended consequences.  `make` is called specifically in the install phase, so `buildPhase` probably needs to be skipped explicitly.
