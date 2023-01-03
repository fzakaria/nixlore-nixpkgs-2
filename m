From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenvBootstrapTools: native aarch64-darwin build
Date: Tue, 03 Jan 2023 15:16:21 +0000
Message-ID: <202347.rc1060682712@nixpkgs.nixlore.dev>
In-Reply-To: <202347.patch.c3693fbfd5a3@nixpkgs.nixlore.dev>
References: <202347@nixpkgs.nixlore.dev> <202347.patch.c3693fbfd5a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202347#discussion_r1060682712
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/darwin/make-bootstrap-tools.nix b/pkgs/stdenv/darwin/make-bootstrap-tools.nix
> @@ -132,15 +132,17 @@ in rec {
>  
>        cp -d ${lib.getLib darwin.libtapi}/lib/libtapi* $out/lib
>  
> -      ${lib.optionalString targetPlatform.isx86_64 ''
> -        cp -rd ${pkgs.darwin.CF}/Library $out
> +      cp -rd ${pkgs.darwin.CF}/Library $out
> +      ${lib.optionalString stdenv.targetPlatform.isAarch64 ''
> +        cp -rd ${pkgs.darwin.libobjc}/lib/* $out/lib/

Both CoreFoundation and libobjc are tbds only on aarch64, but having these allows the CF test to pass.
