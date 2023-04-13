From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] PHP: add new builder for PHP projects
Date: Thu, 13 Apr 2023 01:00:33 +0000
Message-ID: <225401.rc1164819795@nixpkgs.nixlore.dev>
In-Reply-To: <225401@nixpkgs.nixlore.dev>
References: <225401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225401#discussion_r1164819795
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/php/build-php.nix b/pkgs/build-support/php/build-php.nix
> @@ -0,0 +1,102 @@
> +{ stdenvNoCC, lib, writeTextDir, composer, php, unzip, xz }@inputs:
> +
> +let
> +  buildPhpProjectOverride = finalAttrs: previousAttrs:
> +
> +  let
> +    composerLock = finalAttrs.composerLock or "null";

```suggestion
    composerLock = finalAttrs.composerLock or null;
```
