From: "megari" <megari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: add upstream patches for qemu-6.1 regressions
Date: Wed, 03 Nov 2021 15:14:26 +0000
Message-ID: <144446.rc742045616@nixpkgs.nixlore.dev>
In-Reply-To: <144446.patch.d222938650f2@nixpkgs.nixlore.dev>
References: <144446@nixpkgs.nixlore.dev> <144446.patch.d222938650f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144446#discussion_r742045616
X-GitHub-Login: megari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/qemu/default.nix b/pkgs/applications/virtualization/qemu/default.nix
> @@ -97,6 +97,16 @@ stdenv.mkDerivation rec {
> [...]
> +    (fetchpatch {
> +      name = "fix-crash-in-v9fs_walk.patch"; # remove with next release
> +      url = "https://gitlab.com/qemu-project/qemu/-/commit/f83df00900816476cca41bb536e4d532b297d76e.patch";
> +      sha256 = "sha256-LYGbBLS5YVgq8Bf7NVk7HBFxXq34NmZRPCEG79JPwk8=";
> +    })
> +    (fetchpatch {
> +      name = "fix-aio-discard-return-value.patch"; # remove with next release
> +      url = "https://gitlab.com/qemu-project/qemu/-/commit/13a028336f2c05e7ff47dfdaf30dfac7f4883e80.patch";

I am the author of this QEMU patch, and hereby confirm that this is the correct version of the AIO discard bugfix patch, which now resides in upstream QEMU master branch.
