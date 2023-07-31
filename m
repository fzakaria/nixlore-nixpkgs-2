From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/{dcgm,prometheus.exporters.dcgm}: init
Date: Mon, 31 Jul 2023 10:28:26 +0000
Message-ID: <246253.rc1279102856@nixpkgs.nixlore.dev>
In-Reply-To: <246253.patch.7e79ed2fed6c@nixpkgs.nixlore.dev>
References: <246253@nixpkgs.nixlore.dev> <246253.patch.7e79ed2fed6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246253#discussion_r1279102856
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/dcgm.nix b/nixos/modules/services/monitoring/dcgm.nix
> @@ -0,0 +1,208 @@
> [...]
> +        environment = {
> +          # NOTE: Add the libnvidia-ml.so.1 and libnvidia_nscq.so libraries to the LD_LIBRARY_PATH
> +          # using the current NVIDIA driver.
> +          # If we don't we get a failure here:
> +          # https://github.com/NVIDIA/DCGM/blob/7e1012302679e4bb7496483b32dcffb56e528c92/sdk/nvidia/nvml/nvml_loader/nvml_loader.cpp#L199-L212.
> +          # The underlying problem is that DCGM expects the library to be in certain paths:
> +          # https://github.com/NVIDIA/DCGM/blob/7e1012302679e4bb7496483b32dcffb56e528c92/sdk/nvidia/nvml/nvml_loader/nvml_loader.cpp#L126-L131.
> +          LD_LIBRARY_PATH = "${config.hardware.nvidia.package}/lib";

`libnvidia-ml` has a hard dependency on the active kernel driver, so I'm pretty sure this will result in runtime errors if the driver gets updated.

Should probably use `addOpenGLRunpath.driverLink` instead.
