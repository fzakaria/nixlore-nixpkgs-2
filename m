From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildGoModule: Fix overriding with overlay-style stdenv
Date: Wed, 31 Jul 2024 04:39:49 +0000
Message-ID: <225051.rc1697887770@nixpkgs.nixlore.dev>
In-Reply-To: <225051.patch.eed069a5bc40@nixpkgs.nixlore.dev>
References: <225051@nixpkgs.nixlore.dev> <225051.patch.eed069a5bc40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225051#discussion_r1697887770
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/go.section.md b/doc/languages-frameworks/go.section.md
> @@ -62,6 +62,62 @@ The following is an example expression using `buildGoModule`:
> [...]
> +  pet-foo = pkgs.overrideAttrs (
> +    finalAttrs: previousAttrs: {
> +      passthru = previousAttrs.passthru // {
> +        overrideModAttrs = lib.composeExtensions previousAttrs.passthru.overrideModAttrs (
> +          finalModAttrs: previousModAttrs: {
> +            # goModules-specific overriding goes here
> +            postBuild = ''
> +              # Dynamically patche the fetched files

Spotted a typo, and thought of these small improvements:

```suggestion
              # Dynamically patch the fetched files in the `vendor` directory
```

```suggestion
              # Here you have access to the `vendor` directory.
```
