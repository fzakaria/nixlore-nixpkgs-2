From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] PHP: add new builder for PHP projects
Date: Tue, 11 Apr 2023 22:30:47 +0000
Message-ID: <225401.rc1163393742@nixpkgs.nixlore.dev>
In-Reply-To: <225401.rc1163369287@nixpkgs.nixlore.dev>
References: <225401@nixpkgs.nixlore.dev> <225401.rc1163369287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225401#discussion_r1163393742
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

Just stumble upon `composer install --download-only` in the documentation that could to alleviate some of the issues I have mentioned before. Instead of trying to download/extract the dependencies and do the code generation in the same derivation it could be split in two: first the cache is primed using `composer install --download` using a FOD then the code generation is done in another derivation.
We still want to make it reproducible so the random ID that Composer might generate needs to be dealt with. It should however be less likely to require to update all the FOD when updating Composer.
