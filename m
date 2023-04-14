From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] PHP: add new builder for PHP projects
Date: Fri, 14 Apr 2023 16:47:39 +0000
Message-ID: <225401.rc1167069648@nixpkgs.nixlore.dev>
In-Reply-To: <225401@nixpkgs.nixlore.dev>
References: <225401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225401#discussion_r1167069648
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/php/build-php.nix b/pkgs/build-support/php/build-php.nix
> @@ -0,0 +1,140 @@
> [...]
> +  buildPhpProjectOverride = finalAttrs: previousAttrs:
> +
> +  let
> +    composerLock = finalAttrs.composerLock or null;
> +    vendorDir = finalAttrs.vendorDir or "vendor";
> +    php = finalAttrs.php or inputs.php;
> +
> +    composer = if (finalAttrs.pname == "composer") then

Might be better to just take `composer` in `finalAttrs` inject the `phar` just in the `composer` expression, rather than matching on name instead of (inversion of control). The phar does not even need to be publicly available.
