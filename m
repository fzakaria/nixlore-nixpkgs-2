From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl: better check that withPerl=false prevents perl reference
Date: Wed, 26 Jan 2022 18:08:42 +0000
Message-ID: <156776.rc792911039@nixpkgs.nixlore.dev>
In-Reply-To: <156776.rc792460314@nixpkgs.nixlore.dev>
References: <156776@nixpkgs.nixlore.dev> <156776.rc792460314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156776#discussion_r792911039
X-GitHub-Login: thomasjm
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

You mean by customizing the interpreter path fixup hook somehow? I don't know, I've never done that before. I did this stuff in the fixup phase to avoid disrupting the earlier code path where a `postInstall` hook does a substitution for the interpreter path fixup hook to pick up.
