From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl: better check that withPerl=false prevents perl reference
Date: Wed, 26 Jan 2022 18:23:26 +0000
Message-ID: <156776.rc792922318@nixpkgs.nixlore.dev>
In-Reply-To: <156776.rc792460314@nixpkgs.nixlore.dev>
References: <156776@nixpkgs.nixlore.dev> <156776.rc792460314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156776#discussion_r792922318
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

~~By removing the last three lines. The `patchShebangs --build` should ignore perl after that.~~ **edit:** Last three lines actually already are conditional on `withPerl`, so no further action is required.
