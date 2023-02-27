From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jq: 1.6 -> 2022-05-26
Date: Mon, 27 Feb 2023 15:18:23 +0000
Message-ID: <217345.rc1118891807@nixpkgs.nixlore.dev>
In-Reply-To: <217345.rc1113260538@nixpkgs.nixlore.dev>
References: <217345@nixpkgs.nixlore.dev> <217345.rc1113260538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217345#discussion_r1118891807
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/jq/default.nix b/pkgs/development/tools/jq/default.nix
> @@ -8,12 +8,12 @@
> [...]
> -  version = "1.6";
> +  version = "2022-05-26";
>  
>    # Note: do not use fetchpatch or fetchFromGitHub to keep this package available in __bootPackages
> -  src = fetchurl {
> -    url = "https://github.com/stedolan/jq/releases/download/jq-${version}/jq-${version}.tar.gz";
> -    sha256 = "sha256-XejI4pqqP7nMa0e7JymfJxNU67clFOOsytx9OLW7qnI=";
> +  src = builtins.fetchTarball {

If you change it to `fetchFromGitHub` (same with `fetchzip`), you get this when trying to access jq from `stdenv.__bootPackages`:
```
$ nix-instantiate -A stdenv.__bootPackages.jq
error:
       … while calling the 'derivationStrict' builtin

         at <nix/derivation-internal.nix>:9:12:

            8|
            9|   strict = derivationStrict drvAttrs;
             |            ^
           10|

       … while evaluating derivation 'jq-1.6'
         whose name attribute is located at /home/vin/workspace/vcs/nixpkgs/master/pkgs/stdenv/generic/make-derivation.nix:293:7

       … while evaluating attribute 'src' of derivation 'jq-1.6'

         at /home/vin/workspace/vcs/nixpkgs/master/pkgs/development/tools/jq/default.nix:15:3:

           14|   # Note: do not use fetchpatch or fetchFromGitHub to keep this package available in __bootPackages
           15|   src = fetchFromGitHub {
             |   ^
           16|     # url = "https://github.com/stedolan/jq/releases/download/jq-${version}/jq-${version}.tar.gz";

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: function 'anonymous lambda' called with unexpected argument 'nativeBuildInputs'

       at /home/vin/workspace/vcs/nixpkgs/master/pkgs/build-support/fetchurl/boot.nix:5:1:

            4|
            5| { url ? builtins.head urls
             | ^
            6| , urls ? []
```
