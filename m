From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] PHP: add new builder for PHP projects
Date: Sun, 09 Apr 2023 18:26:03 +0000
Message-ID: <225401.rc1161323907@nixpkgs.nixlore.dev>
In-Reply-To: <225401.patch.b22cdf95b6a4@nixpkgs.nixlore.dev>
References: <225401@nixpkgs.nixlore.dev> <225401.patch.b22cdf95b6a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225401#discussion_r1161323907
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/grumphp/default.nix b/pkgs/development/php-packages/grumphp/default.nix
> @@ -1,32 +1,27 @@
> -{ mkDerivation, fetchurl, makeWrapper, lib, php }:
> +{ buildPHPproject, fetchFromGitHub, lib }:
>  
> -mkDerivation (finalAttrs: {
> +buildPHPproject rec {

New derivation factories should support the [`finalAttrs` pattern](https://nixos.org/manual/nixpkgs/unstable/#mkderivation-recursive-attributes).
