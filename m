From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildGoModule: don't inherit build hooks when building go-modules
Date: Wed, 12 Apr 2023 20:43:14 +0000
Message-ID: <225349.rc1164634700@nixpkgs.nixlore.dev>
In-Reply-To: <225349.patch.31e1e1e26f29@nixpkgs.nixlore.dev>
References: <225349@nixpkgs.nixlore.dev> <225349.patch.31e1e1e26f29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225349#discussion_r1164634700
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/go.section.md b/doc/languages-frameworks/go.section.md
> @@ -114,7 +115,16 @@ done
> [...]
> +Many attributes [controlling the build phase hooks](#variables-controlling-the-build-phase) are respected by both `buildGoModule` and `buildGoPackage`. Note that `buildGoModule` reads the following attributes also when building the `vendor/` go-modules fixed output derivation as well:
> +
> +- [`prePatch`](#var-stdenv-prePatch)
> +- [`preBuild`](#var-stdenv-preBuild)
> +- [`patches`](#var-stdenv-patches)
> +- [`patchFlags`](#var-stdenv-patchFlags)
> +- [`postPatch`](#var-stdenv-postPatch)
> +- [`sourceRoot`](#var-stdenv-sourceRoot)

```suggestion
- [`sourceRoot`](#var-stdenv-sourceRoot)
- [`prePatch`](#var-stdenv-prePatch)
- [`patches`](#var-stdenv-patches)
- [`patchFlags`](#var-stdenv-patchFlags)
- [`postPatch`](#var-stdenv-postPatch)
- [`preBuild`](#var-stdenv-preBuild)
```
I would rather sort this by the order the phases are executed than alphabetical
