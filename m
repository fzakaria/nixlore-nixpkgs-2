From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildRustPackage: Add cargoTestFlags
Date: Wed, 24 Feb 2021 12:31:23 +0000
Message-ID: <114219.rc581919653@nixpkgs.nixlore.dev>
In-Reply-To: <114219.rc581837674@nixpkgs.nixlore.dev>
References: <114219@nixpkgs.nixlore.dev> <114219.rc581837674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114219#discussion_r581919653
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

> i tried it, doesn't compile, since the checkFlags are behind the double dash

Ah right, I forgot, that's for passing options to tests.

So, then this looks like a useful addition. However, could you rebase this on the `staging` branch? `buildRustPackage` was rewritten using hooks and is currently in `staging`/`staging-next`. Your addition should then be added to `pkgs/build-support/rust/hooks/cargo-check-hook.sh` and documented in the documentation for `cargoCheckHook`.
