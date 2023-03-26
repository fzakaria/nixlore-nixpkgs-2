From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hardware/intel: add opencl option
Date: Sun, 26 Mar 2023 22:24:41 +0000
Message-ID: <219657.rc1148659393@nixpkgs.nixlore.dev>
In-Reply-To: <219657@nixpkgs.nixlore.dev>
References: <219657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219657#discussion_r1148659393
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/video/intel.nix b/nixos/modules/hardware/video/intel.nix
> @@ -0,0 +1,13 @@
> [...]
> +  options.hardware.intel.opencl.enable = lib.mkEnableOption (lib.mdDoc
> +    "intel opencl runtime (Install icd for Intel GPUs)"
> +  );
> +
> +  config = lib.mkIf config.hardware.intel.opencl.enable {
> +    hardware.opengl.extraPackages = with pkgs; [
> +      intel-compute-runtime
> +      intel-ocl

Having that under video is not fully correct, as it also has parts that only use the CPU, it is more general intel hardware.
