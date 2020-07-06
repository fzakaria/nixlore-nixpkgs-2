From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] add ufetch-nixos package
Date: Mon, 06 Jul 2020 00:09:56 +0000
Message-ID: <91428.rc449934611@nixpkgs.nixlore.dev>
In-Reply-To: <91428.patch.5b0e5c956ceb@nixpkgs.nixlore.dev>
References: <91428@nixpkgs.nixlore.dev> <91428.patch.5b0e5c956ceb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91428#discussion_r449934611
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ufetch-nixos/default.nix b/pkgs/tools/misc/ufetch-nixos/default.nix
> @@ -0,0 +1,22 @@
> +{ stdenv }:
> +
> +stdenv.mkDerivation rec {
> +  name = "ufetch-nixos";
> +  src = ./ufetch-nixos;
> +
> +  phases = "installPhase";

This needs to be a list but it is not recommended to remove phases this way because it removes more than necessary. In this case you are missing `fixupPhase` so `patchShebangsAuto` is not run. See https://github.com/NixOS/nixpkgs/issues/28910.
