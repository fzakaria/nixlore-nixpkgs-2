From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl: better check that withPerl=false prevents perl reference
Date: Wed, 26 Jan 2022 19:07:45 +0000
Message-ID: <156776.rc792955487@nixpkgs.nixlore.dev>
In-Reply-To: <156776.rc792464416@nixpkgs.nixlore.dev>
References: <156776@nixpkgs.nixlore.dev> <156776.rc792464416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156776#discussion_r792955487
X-GitHub-Login: thomasjm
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

> This test shows that's not true

Sorry, I should have said it doesn't allow you to discriminate between different outputs, which presents similar problems for the current logic.

> Even more reason to look into that, so that the difference is either highlighted or that the windows version might be outdated

Well, I wanted to make this as low-impact as possible and not go changing the Windows behavior unnecessarily. But I just made a simplified version, let me push it and see what you think...
