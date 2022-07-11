From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl: better check that withPerl=false prevents perl reference
Date: Mon, 11 Jul 2022 13:47:39 +0000
Message-ID: <156776.rc917954378@nixpkgs.nixlore.dev>
In-Reply-To: <156776.patch.366421efdb73@nixpkgs.nixlore.dev>
References: <156776@nixpkgs.nixlore.dev> <156776.patch.366421efdb73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156776#discussion_r917954378
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openssl/default.nix b/pkgs/development/libraries/openssl/default.nix
> @@ -152,13 +152,8 @@ let
> [...]
> -      # Check to make sure the main output doesn't depend on perl
> -      if grep -r '${buildPackages.perl}' $out; then
> -        echo "Found an erroneous dependency on perl ^^^" >&2
> -        exit 1
> -      fi
> -    '';
> +    disallowedReferences = [ buildPackages.perl ]
> +      ++ lib.optional (!withPerl) perl;

Would this make sense?
```suggestion
    disallowedReferences = lib.optional ((buildPackages.perl != perl) || !withPerl) [ buildPackages.perl ];
```
