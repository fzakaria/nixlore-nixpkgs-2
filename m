From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] PHP: add new builder for PHP projects
Date: Mon, 17 Apr 2023 11:54:21 +0000
Message-ID: <225401.rc1168573185@nixpkgs.nixlore.dev>
In-Reply-To: <225401.patch.affe6418f479@nixpkgs.nixlore.dev>
References: <225401@nixpkgs.nixlore.dev> <225401.patch.affe6418f479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225401#discussion_r1168573185
X-GitHub-Login: SuperSandro2000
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

```suggestion
php.buildPhpProject (finalAttrs: rec {
  pname = "composer";
  version = "2.5.5";

  composer = mkDerivation (finalAttrs: {
    inherit version;
```
Would that work? Is that cleaner?
