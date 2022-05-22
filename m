From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] treewide: enable strictDeps in bootstrap packages
Date: Sun, 22 May 2022 13:34:12 +0000
Message-ID: <173909.rc878863090@nixpkgs.nixlore.dev>
In-Reply-To: <173909.patch.62e002d1cd8e@nixpkgs.nixlore.dev>
References: <173909@nixpkgs.nixlore.dev> <173909.patch.62e002d1cd8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173909#discussion_r878863090
X-GitHub-Login: Ericson2314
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

I would do
```nix
buildInputs = [
  # Hack, cannot depend on bash in the native build without
  # causing infinite recursion during bootstrapping
  (if stdenv.hostPlatform != stdenv.buildPlatform then bash else stdenv.shell)
];
```
instead
