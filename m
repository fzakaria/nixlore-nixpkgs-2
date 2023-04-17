From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] PHP: add new builder for PHP projects
Date: Mon, 17 Apr 2023 16:18:12 +0000
Message-ID: <225401.rc1168979311@nixpkgs.nixlore.dev>
In-Reply-To: <225401.rc1168573185@nixpkgs.nixlore.dev>
References: <225401@nixpkgs.nixlore.dev> <225401.rc1168573185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225401#discussion_r1168979311
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/composer/default.nix b/pkgs/development/php-packages/composer/default.nix
> @@ -1,27 +1,49 @@
> [...]
> +  version = "2.5.5";
>  
> -  src = fetchurl {
> -    url = "https://github.com/composer/composer/releases/download/${version}/composer.phar";
> -    sha256 = "sha256-kc5sv5Rj6uhq6dXCHUL6pgGlGfP7srYjpV7iRngHm9M=";
> -  };
> +  composer = mkDerivation (finalComposerAttrs: {
> +    inherit (finalAttrs) version;

It won't work `rec` scope is not overridable with `overrideAttrs`, which is the whole point of `finalAttrs`. Even if you overrode the outer version, the `inherit`ed `version` would still refer to the scope, not the fixed point.
