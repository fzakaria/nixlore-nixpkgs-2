From: "vobloeb" <vobloeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-esr: use latest Rust
Date: Sat, 24 Jul 2021 15:45:44 +0000
Message-ID: <121290.rc676013857@nixpkgs.nixlore.dev>
In-Reply-To: <121290.patch.903e23ad362e@nixpkgs.nixlore.dev>
References: <121290@nixpkgs.nixlore.dev> <121290.patch.903e23ad362e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121290#discussion_r676013857
X-GitHub-Login: vobloeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
> @@ -90,19 +90,13 @@ let
> [...]
>    # clang LTO on Darwin is broken so the stdenv is not being changed.
> -  # Target the LLVM version that rustc -Vv reports it is built with for LTO.
> -  # rustPackages_1_45 -> LLVM 10, rustPackages -> LLVM 11
>    llvmPackages = if stdenv.isDarwin
>                   then buildPackages.llvmPackages
> -                 else if lib.versionAtLeast rustc.llvm.version "11"
> -                      then buildPackages.llvmPackages_11
> -                      else buildPackages.llvmPackages_10;

`rustPackages` uses llvmPackages_12, not `llvmPackages_11` nor `llvmPackages_11`
