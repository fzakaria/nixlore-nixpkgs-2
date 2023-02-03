From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: build Intel drivers on i686
Date: Fri, 03 Feb 2023 21:56:31 +0000
Message-ID: <214408.rc1096320483@nixpkgs.nixlore.dev>
In-Reply-To: <214408.rc1096290537@nixpkgs.nixlore.dev>
References: <214408@nixpkgs.nixlore.dev> <214408.rc1096290537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214408#discussion_r1096320483
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
> @@ -28,9 +28,9 @@
>        "tegra" # Nvidia Tegra SoCs
>        "v3d" # Broadcom VC5 (Raspberry Pi 4)
>        "vc4" # Broadcom VC4 (Raspberry Pi 0-3)
> -    ] ++ lib.optionals stdenv.isx86_64 [
> -      "iris" # new Intel, could work on non-x86_64 with PCIe cards, but doesn't build as of 22.3.4
> -      "crocus" # Intel legacy, x86_64 only
> +    ] ++ lib.optionals stdenv.isx86 [

`stdenv.hostPlatform.isx86` should be easiest, as we want both bit-ness.
