From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: put targetPrefix in pname
Date: Thu, 13 Apr 2023 13:35:57 +0000
Message-ID: <225936.rc1165533443@nixpkgs.nixlore.dev>
In-Reply-To: <225936.patch.ef65317494f9@nixpkgs.nixlore.dev>
References: <225936@nixpkgs.nixlore.dev> <225936.patch.ef65317494f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225936#discussion_r1165533443
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/rustc.nix b/pkgs/development/compilers/rust/rustc.nix
> @@ -21,7 +21,7 @@ let
>    inherit (lib) optionals optional optionalString concatStringsSep;
>    inherit (darwin.apple_sdk.frameworks) Security;
>  in stdenv.mkDerivation rec {
> -  pname = "rustc";
> +  pname = "${pkgsBuildTarget.targetPackages.stdenv.cc.targetPrefix}rustc";

a bit unrelated to this change: maybe we could extract ``pkgsBuildTarget.targetPackages.stdenv.cc`` into a variable to short this a bit
