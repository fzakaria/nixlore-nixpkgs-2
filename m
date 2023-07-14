From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc962: fix build on Darwin after stdenv rework merge
Date: Fri, 14 Jul 2023 16:26:30 +0000
Message-ID: <243478.rc1263918868@nixpkgs.nixlore.dev>
In-Reply-To: <243478.rc1263896673@nixpkgs.nixlore.dev>
References: <243478@nixpkgs.nixlore.dev> <243478.rc1263896673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243478#discussion_r1263918868
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/common-hadrian.nix b/pkgs/development/compilers/ghc/common-hadrian.nix
> @@ -385,6 +385,10 @@ stdenv.mkDerivation ({
>      "--enable-dwarf-unwind"
>      "--with-libdw-includes=${lib.getDev elfutils}/include"
>      "--with-libdw-libraries=${lib.getLib elfutils}/lib"
> +  ] ++ lib.optionals targetPlatform.isDarwin [

Darwin’s bintools are a mix of LLVM and cctools. Which is which also depends on the LLVM version. I’ll have to double check, but I’m pretty sure they do not set `isLLVM` because they’re not purely LLVM tools (for the same reason the stdenv does not).
