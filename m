From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildGoModule: Fix overriding with overlay-style stdenv
Date: Mon, 29 Jul 2024 05:23:05 +0000
Message-ID: <225051.rc1694574447@nixpkgs.nixlore.dev>
In-Reply-To: <225051.patch.eed069a5bc40@nixpkgs.nixlore.dev>
References: <225051@nixpkgs.nixlore.dev> <225051.patch.eed069a5bc40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225051#discussion_r1694574447
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/go.section.md b/doc/languages-frameworks/go.section.md
> @@ -62,6 +62,82 @@ The following is an example expression using `buildGoModule`:
> [...]
> +}
> +```
> +
> +### Overriding `goModules` (#buildGoModule-goModules-override)
> +
> +As `goModules` would become `""` when the final state of attribute `vendorHash` becomes `null`, overriding `goModules` directly with `goModules.overrideAttrs` may cause error when subsequent overriding specifies `venhorHash = null`.
> +
> +The following Nix expression error out `error: value is a string while a set was expected`, because

Could you write please as a prepending sentence, next to this one, what exactly do the two examples (the not evaluating one and the good one) demonstrate? What does `FOO = "foo";` mean?
