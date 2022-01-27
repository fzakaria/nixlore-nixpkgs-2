From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl: better check that withPerl=false prevents perl reference
Date: Thu, 27 Jan 2022 20:16:03 +0000
Message-ID: <156776.rc793965325@nixpkgs.nixlore.dev>
In-Reply-To: <156776.patch.366421efdb73@nixpkgs.nixlore.dev>
References: <156776@nixpkgs.nixlore.dev> <156776.patch.366421efdb73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156776#discussion_r793965325
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openssl/default.nix b/pkgs/development/libraries/openssl/default.nix
> @@ -152,13 +152,8 @@ let
> [...]
> -    postFixup = lib.optionalString (!stdenv.hostPlatform.isWindows) ''
> -      # Check to make sure the main output doesn't depend on perl
> -      if grep -r '${buildPackages.perl}' $out; then
> -        echo "Found an erroneous dependency on perl ^^^" >&2
> -        exit 1
> -      fi
> -    '';
> +    disallowedReferences = [buildPackages.perl]

Nit: most common way to express a list
```suggestion
    disallowedReferences = [ buildPackages.perl ]
```
