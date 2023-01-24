From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Espressobin firmware
Date: Tue, 24 Jan 2023 01:50:06 +0000
Message-ID: <211673.rc1084751084@nixpkgs.nixlore.dev>
In-Reply-To: <211673.patch.76d2d7953fc4@nixpkgs.nixlore.dev>
References: <211673@nixpkgs.nixlore.dev> <211673.patch.76d2d7953fc4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211673#discussion_r1084751084
X-GitHub-Login: samueldr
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

This name is inaccurate. while this repo is named `mox-boot-builder`, what we're using from that small monorepo is only the firmware that adds support for the hardware random number generator.

 - https://github.com/ARM-software/arm-trusted-firmware/blob/5a53c6c6679e189eda7233232570958263332883/docs/plat/marvell/armada/build.rst?plain=1#L273-L295

I'm not sure what really it should be named. `armada-3720-secure-firmware` wouldn't be bad, but that name would *also* be somewhat wrong, since it's more like `nic-cz-armada-3720-hardware-rng-firmware`. Though that would be a mouthful.

Anyone has suggestions?
