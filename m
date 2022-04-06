From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rust: bindgen fixes
Date: Wed, 06 Apr 2022 08:37:35 +0000
Message-ID: <167499.rc843665829@nixpkgs.nixlore.dev>
In-Reply-To: <167499.rc843664281@nixpkgs.nixlore.dev>
References: <167499@nixpkgs.nixlore.dev> <167499.rc843664281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167499#discussion_r843665829
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/rustfmt.nix b/pkgs/development/compilers/rust/rustfmt.nix
> @@ -1,7 +1,7 @@
> -{ lib, stdenv, rustPlatform, Security }:
> +{ lib, stdenv, rustPlatform, Security, asNightly ? false }:
>  
>  rustPlatform.buildRustPackage rec {
> -  pname = "rustfmt";
> +  pname = if asNightly then "rustfmt-nightly" else "rustfmt";

No preference either way, but sure.
