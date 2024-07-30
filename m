From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildGoModule: Fix overriding with overlay-style stdenv
Date: Tue, 30 Jul 2024 11:27:18 +0000
Message-ID: <225051.rc1696800154@nixpkgs.nixlore.dev>
In-Reply-To: <225051.rc1696550487@nixpkgs.nixlore.dev>
References: <225051@nixpkgs.nixlore.dev> <225051.rc1696550487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225051#discussion_r1696800154
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/go.section.md b/doc/languages-frameworks/go.section.md
> @@ -62,6 +62,56 @@ The following is an example expression using `buildGoModule`:
> [...]
> +
> +```nix
> +let
> +  pet-foo = pkgs.overrideAttrs (finalAttrs: previousAttrs: {
> +      passthru = previousAttrs.passthru // {
> +        overrideModAttrs = lib.composeExtensions previousAttrs.passthru.overrideModAttrs (
> +          finalModAttrs: previousModAttrs: {
> +            # goModules-specific overriding goes here

> Do you have an idea what someone would want to do here?

By searching `overrideModAttrs` across the source tree, I found the following usages:

- Patch the fetched modules using `postBuild` dynamically.
- Disable or shadow the stages inherited from the primary derivation (e.g., `preBuild = ""` or `postPatch = ""`)
- Build vendoring-specific `make` targets in `preBuild`.
- Reimplement `buildPhase` to use the vendoring commands not yet supported by `buildGoModule` (e.g., `go work vendor`).

> Perhaps [using `replace`](https://go.dev/ref/mod#go-mod-file-replace)?

If this change of the `go.mod` also fits into the `postPatch` of the primary derivation, I would prefer placing that in the primary derivation instead. I saw some of such `go.mod` patching in the codebase. A tree-wide fix may help. I need to familiarize myself with Go vendoring. Please correct me if I'm wrong.
