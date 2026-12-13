From: "lepinx" <lepinx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] frigate: add hailo8l support
Date: Sun, 13 Dec 2026 23:13:15 +0000
Message-ID: <591153.rc4906779571@nixpkgs.nixlore.dev>
In-Reply-To: <591153.rc4906686180@nixpkgs.nixlore.dev>
References: <591153@nixpkgs.nixlore.dev> <591153.rc4906686180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591153#discussion_r4906779571
X-GitHub-Login: lepinx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261213231315.hr_8tv5BDpNTGEk52OxvC6eXbLQGnjfSTPBVYXq1p2U@z>

> diff --git a/nixos/modules/services/video/frigate.nix b/nixos/modules/services/video/frigate.nix
> @@ -736,6 +737,9 @@ in
>        pcie.enable = mkDefault withCoralPCI;
>      };
>  
> +    boot.extraModulePackages = lib.optionals withHailo8l [ config.boot.kernelPackages.hailo8 ];
> +    hardware.firmware = lib.optionals withHailo8l [ pkgs.hailo8-firmware ];
> +

Disclosure: drafted with an AI assistant; I verified the device behaviour below on real hardware myself.

Agreed on a separate `hardware.hailo8l`, and that this PR should not carry the driver.

One thing the module needs that the current snippet lacks is the udev mode rule. `hailo_pci` creates `/dev/hailo0` as `root:root 0600`, and a non-root consumer then gets `HAILO_OUT_OF_PHYSICAL_DEVICES`. Upstream ships:

```
SUBSYSTEM=="hailo_chardev", MODE="0666"
```

Kernel note: `hailo_pci` 4.24.0 oopses on 6.18 in `hailo_vdma_buffer_map()` (`mmap_read_lock` with a NULL `mm`) and wedges the card until reboot; it works on 6.12. Probably worth a line in the option description.

I can open the module as its own PR if that is easier to review.
