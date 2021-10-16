From: "cassandracomar" <cassandracomar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia: Preliminary nVidia/AMD PRIME and dynamic power management support
Date: Sat, 16 Oct 2021 20:16:19 +0000
Message-ID: <100519.rc730308770@nixpkgs.nixlore.dev>
In-Reply-To: <100519.patch.44a7573032c8@nixpkgs.nixlore.dev>
References: <100519@nixpkgs.nixlore.dev> <100519.patch.44a7573032c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100519#discussion_r730308770
X-GitHub-Login: cassandracomar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix
> @@ -205,6 +245,7 @@ in
>          ''
>            BusID "${pCfg.nvidiaBusId}"
>            ${optionalString syncCfg.allowExternalGpu "Option \"AllowExternalGpus\""}
> +          ${optionalString cfg.powerManagement.finegrained "Option \"NVreg_DynamicPowerManagement=0x02\""}

[per the docs here](http://download.nvidia.com/XFree86/Linux-x86_64/495.29.05/README/dynamicpowermanagement.html#DriverSettingsfe624), this is in the wrong spot. this option should be set on the `nvidia` kernel module during it's initialization. it's not an Xorg option for initializing the device:

> [this feature] can be enabled or disabled via the NVreg_DynamicPowerManagement nvidia.ko kernel module parameter.

this setting also defaults to on for Ampere and newer cards as of this driver version.
