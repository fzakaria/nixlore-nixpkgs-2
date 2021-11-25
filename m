From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/binfmt: Add QEMU wrapper to preserve argv[0]
Date: Thu, 25 Nov 2021 16:21:40 +0000
Message-ID: <143060.rc757021195@nixpkgs.nixlore.dev>
In-Reply-To: <143060.patch.3011531cf955@nixpkgs.nixlore.dev>
References: <143060@nixpkgs.nixlore.dev> <143060.patch.3011531cf955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143060#discussion_r757021195
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/qemu/binfmt-p-wrapper.nix b/pkgs/applications/virtualization/qemu/binfmt-p-wrapper.nix
> @@ -0,0 +1,28 @@
> [...]
> +#
> +# See comments in binfmt-p-wrapper.c
> +
> +{ lib, stdenv, pkgsStatic, enableDebug ? false }:
> +
> +name: emulator:
> +
> +pkgsStatic.stdenv.mkDerivation {

I'd add a comment about why `pkgsStatic` is required.
