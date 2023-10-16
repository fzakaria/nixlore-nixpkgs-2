From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] olivetin: init at 2023.03.25
Date: Mon, 16 Oct 2023 18:17:27 +0000
Message-ID: <256045.rc1361103340@nixpkgs.nixlore.dev>
In-Reply-To: <256045.patch.50ecedaf8128@nixpkgs.nixlore.dev>
References: <256045@nixpkgs.nixlore.dev> <256045.patch.50ecedaf8128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256045#discussion_r1361103340
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/olivetin/default.nix b/pkgs/tools/admin/olivetin/default.nix
> @@ -0,0 +1,23 @@
> +{ lib, stdenv, fetchurl }:
> +
> +stdenv.mkDerivation rec {

Would you be okay with rewriting this to build from source using `buildGoModule`? Right now we're only able to build for 64-bit linux, but the go compiler supports building for both 64 bit and 32 bit linux and darwin.
