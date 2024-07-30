From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildGoModule: Fix overriding with overlay-style stdenv
Date: Tue, 30 Jul 2024 14:47:18 +0000
Message-ID: <225051.rc1697102719@nixpkgs.nixlore.dev>
In-Reply-To: <225051.rc1696548746@nixpkgs.nixlore.dev>
References: <225051@nixpkgs.nixlore.dev> <225051.rc1696548746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225051#discussion_r1697102719
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/go.section.md b/doc/languages-frameworks/go.section.md
> @@ -62,6 +62,56 @@ The following is an example expression using `buildGoModule`:
> [...]
> +}
> +```
> +
> +### Overriding `goModules` (#buildGoModule-goModules-override)
> +
> +In the past, overriding `<pkg>.goModules` was virtually impossible (see [#86349](https://github.com/NixOS/nixpkgs/issues/86349)). Now, it is possible to override its `outputHash` and unwrapping/patching attributes by overriding `vendorHash` and corresponding attributes in the primary derivation.
> +
> +Overriding `<pkg>.goModules` by calling `goModules.overrideAttrs` is still unsupported. This is because when the final state of attribute `vendorHash` becomes `null`, `goModules` becomes `""`. Alternatively, the primary derivation provides an overridable `passthru.overrideModAttrs` to store the attribute overlay implicitly taken by `goModules.overrideAttrs`.

OK now that I understand what attributes you meant, here's a suggestion based on my previous one:
```suggestion
Overriding `<pkg>.goModules` by calling `goModules.overrideAttrs` is unsupported, but it is possible to override the `outputHash`, and the `pre`/`post` hooks for the build and patch phases of both the main derivation and the `goModules` derivation. Alternatively, the primary derivation provides a `passthru.overrideModAttrs` function to store the attribute overlay implicitly taken by `goModules.overrideAttrs`. Here's an example usage of `overrideModAttrs`:
```
