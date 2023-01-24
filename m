From: "ManoftheSea" <ManoftheSea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Espressobin firmware
Date: Tue, 24 Jan 2023 04:03:13 +0000
Message-ID: <211673.rc1084796984@nixpkgs.nixlore.dev>
In-Reply-To: <211673.rc1084751084@nixpkgs.nixlore.dev>
References: <211673@nixpkgs.nixlore.dev> <211673.rc1084751084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211673#discussion_r1084796984
X-GitHub-Login: ManoftheSea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/mox-boot-builder/default.nix b/pkgs/misc/mox-boot-builder/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +, lib
> +, fetchgit
> +, buildPackages
> +, pkgsCross
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "mox-boot-builder";

As far as I am aware, there are two versions of BL32 software for armada 3700 (a3k) chips: the initial marvell code which does nothing more than programs some efuses, and the turris code which provides the hwrng.  Turris can sign their firmware for their Mox boards; here we use it unsigned.  I have offered "nic-cz-armada-bl32-unsigned-firmware".
