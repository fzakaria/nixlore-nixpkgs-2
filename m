From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dmd: made derivation compile when overriding to certain older versions
Date: Sun, 22 May 2022 23:11:46 +0000
Message-ID: <152988.rc878939087@nixpkgs.nixlore.dev>
In-Reply-To: <152988.patch.e4650d6d6ca9@nixpkgs.nixlore.dev>
References: <152988@nixpkgs.nixlore.dev> <152988.patch.e4650d6d6ca9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152988#discussion_r878939087
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dmd/default.nix b/pkgs/development/compilers/dmd/default.nix
> @@ -63,15 +63,15 @@ stdenv.mkDerivation rec {
> 
>    # Migrates D1-style operator overloads in DMD source, to allow building with
>    # a newer DMD
> -  lib.optionalString (builtins.compareVersions version "2.088.0" < 0) ''
> +  lib.optionalString (lib.versionOlder version "2.088.0") ''
>      patch -p1 -F3 --directory=dmd -i ${(fetchpatch {

This commit should be squashed
