From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Add SerenityOS as target
Date: Sat, 13 Aug 2022 19:56:50 +0000
Message-ID: <186484.rc945184276@nixpkgs.nixlore.dev>
In-Reply-To: <186484@nixpkgs.nixlore.dev>
References: <186484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186484#discussion_r945184276
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/serenity/bootstrap-build/default.nix b/pkgs/os-specific/serenity/bootstrap-build/default.nix
> @@ -0,0 +1,109 @@
> +{ lib, stdenvNoCC, buildPackages, bootstrap-source, bootstrap-toolchain
> +, cmake, ninja, unzip, removeReferencesTo }:
> +
> +let
> +  serenity_arch = stdenvNoCC.targetPlatform.parsed.cpu.name;
> +
> +  tzdb_version = "2022a";
> +  tzdb = buildPackages.fetchurl {

Is this version sensitive? In principle we have this already in nixpkgs, (admittedly clunky) `builtins.head tzdata.src`.
