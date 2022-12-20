From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsCross.musl64.go: fix build
Date: Tue, 20 Dec 2022 12:12:21 +0000
Message-ID: <202856.rc1053248691@nixpkgs.nixlore.dev>
In-Reply-To: <202856.rc1052444823@nixpkgs.nixlore.dev>
References: <202856@nixpkgs.nixlore.dev> <202856.rc1052444823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202856#discussion_r1053248691
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/go/1.19.nix b/pkgs/development/compilers/go/1.19.nix
> @@ -141,13 +141,13 @@ stdenv.mkDerivation rec {
>      # Contains the wrong perl shebang when cross compiling,
>      # since it is not used for anything we can deleted as well.
>      rm src/regexp/syntax/make_perl_groups.pl
> -  '' + (if (stdenv.buildPlatform != stdenv.hostPlatform) then ''
> +  '' + (if (stdenv.buildPlatform.system != stdenv.hostPlatform.system) then ''

Okay, that is not obvious. Maybe this should be floated out in a `goThinksWeAreCrossCompiling` binding or similar.
