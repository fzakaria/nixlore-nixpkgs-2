From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: put targetPrefix in pname
Date: Thu, 13 Apr 2023 14:08:09 +0000
Message-ID: <225936.rc1165584821@nixpkgs.nixlore.dev>
In-Reply-To: <225936.rc1165533443@nixpkgs.nixlore.dev>
References: <225936@nixpkgs.nixlore.dev> <225936.rc1165533443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225936#discussion_r1165584821
X-GitHub-Login: alyssais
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

I thought about it — we'd want to do the same for the other versions, since they're all used together.
