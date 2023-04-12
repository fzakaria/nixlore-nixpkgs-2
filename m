From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] PHP: add new builder for PHP projects
Date: Wed, 12 Apr 2023 07:34:01 +0000
Message-ID: <225401.rc1163739193@nixpkgs.nixlore.dev>
In-Reply-To: <225401.rc1163369287@nixpkgs.nixlore.dev>
References: <225401@nixpkgs.nixlore.dev> <225401.rc1163369287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225401#discussion_r1163739193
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

> Apparently it does on some conditions:

This is only for a specific version, there is no guarantee across different Composer version.

> I just added `--apcu-autoloader-prefix=` so the issue with apcu is fixed as well.

According to the Composer documentation it implicitly enables `--apcu-autoloader`, not sure if it something we want. We probably want to make sure the APCu loader is never enabled in the `composer.json`. We can take advantages of the level 2 optimization using `--classmap-authoritative` since anyway no class can be added at runtime.
