From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildGoModule: Fix overriding with overlay-style stdenv
Date: Tue, 30 Jul 2024 02:46:18 +0000
Message-ID: <225051.rc1696196458@nixpkgs.nixlore.dev>
In-Reply-To: <225051.rc1694569437@nixpkgs.nixlore.dev>
References: <225051@nixpkgs.nixlore.dev> <225051.rc1694569437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225051#discussion_r1696196458
X-GitHub-Login: ShamrockLee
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

Thank you very much for rephrasing it!

> In the past, overriding `${pkg}.goModules` was the only way to override them

It was also impossible to override `goModules` since it was not even exposed as an overridable attribute (overriding `passthru.goModules` doesn't affect the primary derivation). The only workaround is a hack of the packages dependent `buildGoModule` through the `<pkg>.override` interface (https://github.com/NixOS/nixpkgs/issues/86349#issuecomment-624489806).

With this PR applied, we could override the `venhorHash` and `modRoot` attributes from the primary derivation. As for other overriding specific to `goModules`,  I would like to inform the reader to override `passthru.overrideModAttrs` instead.
