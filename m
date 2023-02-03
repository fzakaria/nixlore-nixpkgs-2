From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] meta.pkgConfigModules: Init convention
Date: Fri, 03 Feb 2023 13:30:09 +0000
Message-ID: <214304.rc1095801277@nixpkgs.nixlore.dev>
In-Reply-To: <214304.patch.6e4a1b18d995@nixpkgs.nixlore.dev>
References: <214304@nixpkgs.nixlore.dev> <214304.patch.6e4a1b18d995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214304#discussion_r1095801277
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/pkg-config.section.md b/doc/languages-frameworks/pkg-config.section.md
> @@ -4,6 +4,46 @@
> [...]
> +Packages should set `meta.pkgConfigProvides` with the list of package config modules they provide.
> +They should also use `testers.testMetaPkgConfig` to check that the final built package matches that list.
> +A good example of both these things is zlib:
> +
> +```
> +{ zlib, ... }:
> +
> +stdenv.mkDerivation (finalAttrs: rec {

```suggestion
stdenv.mkDerivation (finalAttrs: {
```
