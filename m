From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xbar: init at 2.1.7-beta
Date: Sun, 25 Feb 2024 22:47:33 +0000
Message-ID: <209794.rc1501914713@nixpkgs.nixlore.dev>
In-Reply-To: <209794.patch.c304abf7cf0e@nixpkgs.nixlore.dev>
References: <209794@nixpkgs.nixlore.dev> <209794.patch.c304abf7cf0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209794#discussion_r1501914713
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xb/xbar/package.nix b/pkgs/by-name/xb/xbar/package.nix
> @@ -0,0 +1,28 @@
> +{ lib, stdenvNoCC, fetchurl, undmg, ... }:
> +
> +stdenvNoCC.mkDerivation (finalAttrs: {
> +  pname = "xbar";
> +  version = "2.1.7-beta";
> +  src = fetchurl {
> +    url = "https://github.com/matryer/xbar/releases/download/v${finalAttrs.version}/xbar.v${finalAttrs.version}.dmg";
> +    sha256 = "sha256-Cn6nxA5NTi7M4NrjycN3PUWd31r4Z0T3DES5+ZAbxz8=";

Afaik this is undesirable for nixpkgs, particularly for open source software. xbar is open source and released under the MIT license, I would assume we want to compile it from source here.
