From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildGoModule: Fix overriding with overlay-style stdenv
Date: Mon, 29 Jul 2024 05:17:41 +0000
Message-ID: <225051.rc1694569437@nixpkgs.nixlore.dev>
In-Reply-To: <225051.patch.eed069a5bc40@nixpkgs.nixlore.dev>
References: <225051@nixpkgs.nixlore.dev> <225051.patch.eed069a5bc40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225051#discussion_r1694569437
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/go.section.md b/doc/languages-frameworks/go.section.md
> @@ -62,6 +62,82 @@ The following is an example expression using `buildGoModule`:
> [...]
> +    }
> +  );
> +}
> +```
> +
> +### Overriding `goModules` (#buildGoModule-goModules-override)
> +
> +As `goModules` would become `""` when the final state of attribute `vendorHash` becomes `null`, overriding `goModules` directly with `goModules.overrideAttrs` may cause error when subsequent overriding specifies `venhorHash = null`.

A humble suggestion:

```suggestion
When the final state of attribute `vendorHash` becomes `null`, `goModules` becomes `""`. Hence, overriding `goModules` directly with `goModules.overrideAttrs` may cause error when subsequent overriding specifies `venhorHash = null`.
```

Another suggestion:

```suggestion
In the past, overriding `${pkg}.goModules` was the only way to override them (see [#86349](https://github.com/NixOS/nixpkgs/issues/86349)). Now, it is possible to directly override them by overriding the main derivation, and overriding `${pkg}.goModules` is unsupported. This is because when the final state of attribute `vendorHash` becomes `null`, `goModules` becomes `""`.
```

It is better to write the main point of the sentence first IMO.
