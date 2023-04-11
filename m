From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] PHP: add new builder for PHP projects
Date: Tue, 11 Apr 2023 21:54:44 +0000
Message-ID: <225401.rc1163369287@nixpkgs.nixlore.dev>
In-Reply-To: <225401@nixpkgs.nixlore.dev>
References: <225401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225401#discussion_r1163369287
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/php/build-php.nix b/pkgs/build-support/php/build-php.nix
> @@ -0,0 +1,106 @@
> [...]
> +
> +      mkdir -p $out
> +      cp -ar ${vendorDir} $out/
> +
> +      runHook postInstall
> +    '';
> +
> +    outputHashMode = "recursive";

Composer does not guarantee stability of what it outputs in `vendor/`, this is likely to be a deal breaker for `nixpkgs` because it means that even upgrading to another bugfix version might requires to update all the hashes. If you consider a security fix that would need to be backported to the stable branch the situation would not be great.

This is not a theoretical issue, looking at the changes made to the test fixtures for `vendor/autoload.php` it occurred at least twice in the last year : https://github.com/composer/composer/commit/0a2846cb246ca8bf1430ee1f1f15be6924066e9a and https://github.com/composer/composer/commit/205ba378255a686e7f0739bd02c06f5f6cf691c8

Also some parts of the generation seems to be dependent on the environment, it looks like the autoload generator tries to use APCu if possible (with a random prefix if none was set) : https://github.com/composer/composer/blob/4e1774518002b0be4365fe62ce220b2011c2b4bf/src/Composer/Autoload/AutoloadGenerator.php#L1008
