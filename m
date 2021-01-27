From: "lzmartinico" <lzmartinico@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linuxPackages.isgx: init at 2.11
Date: Wed, 27 Jan 2021 17:43:41 +0000
Message-ID: <109013.rc565507519@nixpkgs.nixlore.dev>
In-Reply-To: <109013.patch.5d5ed1a59cc4@nixpkgs.nixlore.dev>
References: <109013@nixpkgs.nixlore.dev> <109013.patch.5d5ed1a59cc4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109013#discussion_r565507519
X-GitHub-Login: lzmartinico
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/isgx/default.nix b/pkgs/os-specific/linux/isgx/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +
> +  hardeningDisable = [ "pic" ];
> +
> +  nativeBuildInputs = kernel.moduleBuildDependencies;
> +
> +  makeFlags = [
> +    "KDIR=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
> +    "ARCH=${stdenv.hostPlatform.platform.kernelArch}"

This should be replaced with stdenv.hostPlatform.linuxArch (see 8929989614589ee3acd070a6409b2b9700c92d65)
