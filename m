From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildRustPackage: Add cargoTestFlags
Date: Wed, 24 Feb 2021 12:32:49 +0000
Message-ID: <114219.rc581920480@nixpkgs.nixlore.dev>
In-Reply-To: <114219.rc581837674@nixpkgs.nixlore.dev>
References: <114219@nixpkgs.nixlore.dev> <114219.rc581837674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114219#discussion_r581920480
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/default.nix b/pkgs/build-support/rust/default.nix
> @@ -239,7 +240,7 @@ stdenv.mkDerivation ((removeAttrs args ["depsExtraArgs"]) // lib.optionalAttrs u
>    '';
>  
>    checkPhase = args.checkPhase or (let
> -    argstr = "${lib.optionalString (checkType == "release") "--release"} --target ${target} --frozen";
> +    argstr = "${lib.optionalString (checkType == "release") "--release"} --target ${target} --frozen ${builtins.concatStringsSep " " cargoTestFlags}";

BTW, it may be easier to redo this in staging rather than trying to rebase this PR. Feel free to close this PR and open a new one and ping me. Of course, if you prefer to rebase this PR, that's fine too!
