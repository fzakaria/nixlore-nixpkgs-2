From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc962: fix build on Darwin after stdenv rework merge
Date: Fri, 14 Jul 2023 16:30:47 +0000
Message-ID: <243478.rc1263923019@nixpkgs.nixlore.dev>
In-Reply-To: <243478.rc1263896673@nixpkgs.nixlore.dev>
References: <243478@nixpkgs.nixlore.dev> <243478.rc1263896673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243478#discussion_r1263923019
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/common-hadrian.nix b/pkgs/development/compilers/ghc/common-hadrian.nix
> @@ -385,6 +385,10 @@ stdenv.mkDerivation ({
>      "--enable-dwarf-unwind"
>      "--with-libdw-includes=${lib.getDev elfutils}/include"
>      "--with-libdw-libraries=${lib.getLib elfutils}/lib"
> +  ] ++ lib.optionals targetPlatform.isDarwin [

Okay, makes sense. The build should succeed as well with pure cctools I'm guessing? If so, everything's fine.
