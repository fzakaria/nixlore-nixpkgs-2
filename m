From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] PHP: add new builder for PHP projects
Date: Fri, 14 Apr 2023 19:28:50 +0000
Message-ID: <225401.rc1167210429@nixpkgs.nixlore.dev>
In-Reply-To: <225401.rc1167069648@nixpkgs.nixlore.dev>
References: <225401@nixpkgs.nixlore.dev> <225401.rc1167069648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225401#discussion_r1167210429
X-GitHub-Login: drupol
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

Fixed
