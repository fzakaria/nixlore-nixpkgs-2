From: "kilianar" <kilianar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: use lib.optionalAttrs
Date: Wed, 15 Feb 2023 08:43:53 +0000
Message-ID: <216365.rc1106813966@nixpkgs.nixlore.dev>
In-Reply-To: <216365.patch.099935b62402@nixpkgs.nixlore.dev>
References: <216365@nixpkgs.nixlore.dev> <216365.patch.099935b62402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216365#discussion_r1106813966
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/release/source-tarball.nix b/pkgs/build-support/release/source-tarball.nix
> @@ -117,7 +117,7 @@ stdenv.mkDerivation (
>        version = version + versionSuffix;
>      };
>  
> -    meta = (if args ? meta then args.meta else {}) // {
> +    meta = (lib.optionalAttrs (args ? meta) args.meta) // {

`lib` isn't passed as an argument, causing the build to fail:
```
error: undefined variable 'lib'

       at /var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/mr-est/ofborg-evaluator-1/pkgs/build-support/release/source-tarball.nix:120:13:

          119|
          120|     meta = (lib.optionalAttrs (args ? meta) args.meta) // {
             |             ^
          121|       description = "Source distribution";

       … while calling 'sourceTarball'
```
