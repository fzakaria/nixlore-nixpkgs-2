From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl: better check that withPerl=false prevents perl reference
Date: Wed, 26 Jan 2022 09:46:56 +0000
Message-ID: <156776.rc792464416@nixpkgs.nixlore.dev>
In-Reply-To: <156776.patch.366421efdb73@nixpkgs.nixlore.dev>
References: <156776@nixpkgs.nixlore.dev> <156776.patch.366421efdb73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156776#discussion_r792464416
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openssl/default.nix b/pkgs/development/libraries/openssl/default.nix
> @@ -163,6 +158,17 @@ let
> [...]
> +      substituteInPlace $bin/bin/c_rehash --replace ${buildPackages.perl}/bin/perl "/usr/bin/env perl"
> +      substituteInPlace $bin/bin/c_rehash --replace ${perl}/bin/perl "/usr/bin/env perl"
> +
> +      # Check to make sure the bin output doesn't depend on perl
> +      if grep -r '${buildPackages.perl}' $bin; then
> +        echo "Found an erroneous dependency on perl in bin output ^^^" >&2
> +        exit 1
> +      fi

This is a copy-paste from above. Better be merged, or even better if `disallowedReferences` can be used.
