From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] custom-sysroot: replace preferLocalBuild with runCommandLocal
Date: Tue, 10 Aug 2021 13:35:01 +0000
Message-ID: <133195.rc686024724@nixpkgs.nixlore.dev>
In-Reply-To: <133195.patch.5701e5423950@nixpkgs.nixlore.dev>
References: <133195@nixpkgs.nixlore.dev> <133195.patch.5701e5423950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133195#discussion_r686024724
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/sysroot/default.nix b/pkgs/build-support/rust/sysroot/default.nix
> @@ -1,25 +1,21 @@
> [...]
>  
>  { shortTarget, originalCargoToml, target, RUSTFLAGS }:
>  
>  let
> -  cargoSrc = stdenv.mkDerivation {
> -    name = "cargo-src";
> -    preferLocalBuild = true;
> -    phases = [ "installPhase" ];

Basically removes the usage of phases and uses a more fitting build command.
