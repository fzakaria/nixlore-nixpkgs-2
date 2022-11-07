From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modules/programs/dconf: redesign profiles
Date: Mon, 07 Nov 2022 19:39:37 +0000
Message-ID: <189099.rc1015827518@nixpkgs.nixlore.dev>
In-Reply-To: <189099.patch.0967cce18586@nixpkgs.nixlore.dev>
References: <189099@nixpkgs.nixlore.dev> <189099.patch.0967cce18586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189099#discussion_r1015827518
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/dconf/utils.nix b/pkgs/development/libraries/dconf/utils.nix
> @@ -0,0 +1,13 @@
> +{ stdenvNoCC, dconf }:
> +
> +{
> +  # Builds a dconf database from a keyfile directory
> +  mkDconfDb = dir: stdenvNoCC.mkDerivation {

Maybe use `runCommand` instead?
