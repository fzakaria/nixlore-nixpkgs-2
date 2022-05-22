From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] treewide: enable strictDeps in bootstrap packages
Date: Sun, 22 May 2022 20:34:52 +0000
Message-ID: <173909.rc878922340@nixpkgs.nixlore.dev>
In-Reply-To: <173909.rc878863090@nixpkgs.nixlore.dev>
References: <173909@nixpkgs.nixlore.dev> <173909.rc878863090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173909#discussion_r878922340
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/parsing/bison/default.nix b/pkgs/development/tools/parsing/bison/default.nix
> @@ -18,6 +18,11 @@ stdenv.mkDerivation rec {
>    # Otherwise tests fail due to incorrect unicode symbol oconversion.
>    configurePlatforms = [ "build" "host" ];
>  
> +  # there's a /bin/sh shebang in bin/yacc which when no strictDeps is patched with the build stdenv shell
> +  # however when cross-compiling it would still be patched with the build stdenv shell which would be wrong
> +  # cannot add bash to buildInputs due to infinite recursion
> +  strictDeps = stdenv.hostPlatform != stdenv.buildPlatform;

This is already true by default, but making it explicit sounds ok to me
