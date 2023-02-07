From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] meta.pkgConfigModules: Init convention
Date: Tue, 07 Feb 2023 12:10:31 +0000
Message-ID: <214304.rc1098577468@nixpkgs.nixlore.dev>
In-Reply-To: <214304.patch.6e4a1b18d995@nixpkgs.nixlore.dev>
References: <214304@nixpkgs.nixlore.dev> <214304.patch.6e4a1b18d995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214304#discussion_r1098577468
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/pkg-config.section.md b/doc/languages-frameworks/pkg-config.section.md
> @@ -4,6 +4,48 @@
> [...]
> +
> +```
> +{ pkg-config, testers, ... }:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  ...
> +
> +  nativeBuildInputs = [ pkg-config validatePkgConfig ];

Is the plan to drop the validation config hook in the future?

Why isn't the hook always called if we have the meta attribute? In case it breaks we could easily turn it off with another one.

Also why isn't it called validatePkgConfigHook? People are used to that hooks are called automatically and would think they need to call some script here.
