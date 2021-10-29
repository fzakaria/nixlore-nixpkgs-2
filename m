From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "makeRustPlatform: allow to easily override stdenv"
Date: Fri, 29 Oct 2021 07:34:07 +0000
Message-ID: <143580.rc738998844@nixpkgs.nixlore.dev>
In-Reply-To: <143580.patch.00334d352f29@nixpkgs.nixlore.dev>
References: <143580@nixpkgs.nixlore.dev> <143580.patch.00334d352f29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143580#discussion_r738998844
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/make-rust-platform.nix b/pkgs/development/compilers/rust/make-rust-platform.nix
> @@ -9,27 +9,27 @@ rec {
>  
>    fetchCargoTarball = buildPackages.callPackage ../../../build-support/rust/fetchCargoTarball.nix {
>      git = buildPackages.gitMinimal;
> -    inherit stdenv cargo;

It could be simply this `stdenv` override that breaks it. The rest should not affect the hash sum.
