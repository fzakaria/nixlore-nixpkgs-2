From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] PHP: add new builder for PHP projects
Date: Mon, 17 Apr 2023 12:00:20 +0000
Message-ID: <225401.rc1168579322@nixpkgs.nixlore.dev>
In-Reply-To: <225401.r1387859335@nixpkgs.nixlore.dev>
References: <225401@nixpkgs.nixlore.dev> <225401.r1387859335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225401#discussion_r1168579322
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/php/build-php.nix b/pkgs/build-support/php/build-php.nix
> @@ -0,0 +1,145 @@
> [...]
> +
> +let
> +  buildPhpProjectOverride = finalAttrs: previousAttrs:
> +
> +  let
> +    composerLock = finalAttrs.composerLock or null;
> +    php = finalAttrs.php or inputs.php;
> +    composer = finalAttrs.composer or inputs.php.packages.composer;

```suggestion
{ stdenvNoCC, lib, writeTextDir, php, unzip, xz, git, makeBinaryWrapper, jq }:

let
  buildPhpProjectOverride = finalAttrs: previousAttrs:

  let
    composerLock = finalAttrs.composerLock or null;
    php = finalAttrs.php or php;
    composer = finalAttrs.composer or php.packages.composer;
```
same as in the other comment. I think we only really use @inputs (or more commonly @args) we we are capturing inputs via ``...``.
