From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnumake: unconditionally disable guileSupport on bootstrap
Date: Fri, 15 Jul 2022 06:40:27 +0000
Message-ID: <181536.rc921859647@nixpkgs.nixlore.dev>
In-Reply-To: <181536.rc921640262@nixpkgs.nixlore.dev>
References: <181536@nixpkgs.nixlore.dev> <181536.rc921640262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181536#discussion_r921859647
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/gnumake/default.nix b/pkgs/development/tools/build-managers/gnumake/default.nix
> @@ -1,4 +1,6 @@
> -{ lib, stdenv, fetchurl, guileSupport ? false, pkg-config, guile }:
> +{ lib, stdenv, fetchurl, guileSupport ? false, inBootstrap ? false, pkg-config, guile }:
> +
> +let guileEnabled = guileSupport && !inBootstrap; in

Can you elaborate? AFAIU `assert` would fail the evaluation. The intent here is not to fail `gnumake.override { guileSupport = true; }` evaluation (be it evaluated in the middle of bootstrap or as a leaf package).
