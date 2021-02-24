From: "cheriimoya" <cheriimoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildRustPackage: Add cargoTestFlags
Date: Wed, 24 Feb 2021 15:04:31 +0000
Message-ID: <114219.rc582035055@nixpkgs.nixlore.dev>
In-Reply-To: <114219.rc581837674@nixpkgs.nixlore.dev>
References: <114219@nixpkgs.nixlore.dev> <114219.rc581837674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114219#discussion_r582035055
X-GitHub-Login: cheriimoya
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

okay, i think i messed up, i checked out staging and applied the changes from scratch, afterwards i force pushed to my branch and changed the target branch in github... it seems like 12 additional people got tagged while doing so
