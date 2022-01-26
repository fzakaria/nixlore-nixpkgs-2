From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl: better check that withPerl=false prevents perl reference
Date: Wed, 26 Jan 2022 09:42:17 +0000
Message-ID: <156776.rc792460314@nixpkgs.nixlore.dev>
In-Reply-To: <156776.patch.366421efdb73@nixpkgs.nixlore.dev>
References: <156776@nixpkgs.nixlore.dev> <156776.patch.366421efdb73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156776#discussion_r792460314
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openssl/default.nix b/pkgs/development/libraries/openssl/default.nix
> @@ -163,6 +158,17 @@ let
>          echo "Found an erroneous dependency on perl ^^^" >&2
>          exit 1
>        fi
> +    '' + lib.optionalString (!withPerl) ''
> +      # If withPerl is disabled, clear out any references to perl that remain in the bin output
> +      # (after the postInstall hook above and fixup phase have run)
> +      substituteInPlace $bin/bin/c_rehash --replace ${buildPackages.perl}/bin/perl "/usr/bin/env perl"
> +      substituteInPlace $bin/bin/c_rehash --replace ${perl}/bin/perl "/usr/bin/env perl"

https://github.com/NixOS/nixpkgs/blob/83e00a588d25210f91af0cc55aa96220b0fc73d1/pkgs/development/libraries/openssl/default.nix#L55-L59
Can it be addressed here?
