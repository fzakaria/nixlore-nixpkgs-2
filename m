From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add build target support
Date: Fri, 23 Apr 2021 04:15:21 +0000
Message-ID: <120249.rc618926326@nixpkgs.nixlore.dev>
In-Reply-To: <120249.patch.d725ac794286@nixpkgs.nixlore.dev>
References: <120249@nixpkgs.nixlore.dev> <120249.patch.d725ac794286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120249#discussion_r618926326
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -464,7 +464,7 @@ stdenv.mkDerivation ({
>    installPhase = ''
>      runHook preInstall
>  
> -    ${if !isLibrary then "${setupCommand} install" else ''
> +    ${if !isLibrary then "${setupCommand} copy ${buildTarget}" else ''

Do `install` and `copy` do the exact same thing here?  Is there no difference in the output derivation?

Would you be able to provide some proof that this doesn't actually break anything?

I'm imagining taking a bunch of popular Haskell packages (where `isLibrary` is set to false), compiling them both with this PR and without, and showing that the output derivations are identical.

I'm somewhat surprised that this would cause so many rebuilds, especially since it should only affect non-library Haskell executables.  I thought we just didn't have too many of those in nixpkgs.
