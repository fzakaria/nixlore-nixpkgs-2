From: "GoogleBot42" <GoogleBot42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia: Add Reverse Prime Sync
Date: Tue, 22 Mar 2022 01:00:29 +0000
Message-ID: <165188.rc831682328@nixpkgs.nixlore.dev>
In-Reply-To: <165188.patch.458c1628ee0a@nixpkgs.nixlore.dev>
References: <165188@nixpkgs.nixlore.dev> <165188.patch.458c1628ee0a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165188#discussion_r831682328
X-GitHub-Login: GoogleBot42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix
> @@ -249,35 +316,31 @@ in
> [...]
>        name = "nvidia";
>        modules = [ nvidia_x11.bin ];
> -      display = !offloadCfg.enable;
> -      deviceSection = optionalString primeEnabled
> -        ''
> -          BusID "${pCfg.nvidiaBusId}"
> -          ${optionalString syncCfg.allowExternalGpu "Option \"AllowExternalGpus\""}
> -          ${optionalString cfg.powerManagement.finegrained "Option \"NVreg_DynamicPowerManagement=0x02\""}

This option doesn't belong here.  It is a kernel option. It has been just ignored by Xorg up to this point.
