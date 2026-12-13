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

> diff --git a/nixos/modules/services/video/frigate.nix b/nixos/modules/services/video/frigate.nix
> @@ -736,6 +737,9 @@ in
>        pcie.enable = mkDefault withCoralPCI;
>      };
>  
> +    boot.extraModulePackages = lib.optionals withHailo8l [ config.boot.kernelPackages.hailo8 ];
> +    hardware.firmware = lib.optionals withHailo8l [ pkgs.hailo8-firmware ];
> +


Agreed, and `hardware.coral` is a good template. One thing that belongs in that module and
is easy to miss: **the udev mode rule**. `hailo_pci` creates `/dev/hailo0` as `root:root
0600`, so any consumer that is not root gets `HAILO_OUT_OF_PHYSICAL_DEVICES` (or `EACCES`
from `hailortcli`) even with the module loaded and the firmware in place. I hit exactly
this with Frigate, which runs as an unprivileged user.

`hailort-drivers` ships `51-hailo-udev.rules`:

```
SUBSYSTEM=="hailo_chardev", MODE="0666"
```

So the shape would be, mirroring how coral sets `SUBSYSTEM=="apex",MODE="0660",GROUP="coral"`:

```nix
{ config, lib, pkgs, ... }:

let
  cfg = config.hardware.hailo8l;
in
{
  options.hardware.hailo8l.enable =
    lib.mkEnableOption "Hailo-8/8L PCIe accelerator support";

  config = lib.mkIf cfg.enable {
    boot.extraModulePackages = [ config.boot.kernelPackages.hailo8 ];
    boot.kernelModules = [ "hailo_pci" ];
    hardware.firmware = [ pkgs.hailo8-firmware ];

    # The driver probes the card as root:root 0600; without the mode rule every
    # unprivileged consumer (Frigate, a service user) fails to open the device
    # with EACCES / HAILO_OUT_OF_PHYSICAL_DEVICES. Same rule the upstream
    # hailort-drivers package installs (51-hailo-udev.rules).
    services.udev.extraRules = ''
      SUBSYSTEM=="hailo_chardev", MODE="0666"
    '';
  };
}
```

and in the frigate module the two lines collapse into
`hardware.hailo8l.enable = lib.mkDefault withHailo8l;`.

Two notes from running this on real hardware (Hailo-8L, `1e60:2864`, firmware 4.24.0),
in case they're worth documenting in the module:

1. **Kernel range.** `hailo_pci` 4.24.0 oopses on Linux 6.18 in
   `hailo_vdma_buffer_map()` (`mmap_read_lock(current->mm)` with a NULL `mm`, `RIP:
   down_read`, `CR2: 0xb8`). The faulting task dies holding the device mutex, so the card
   wedges until reboot — and `hailortcli scan` still lists it, which makes it look like a
   userspace problem. It works on 6.12 LTS. I'm raising it with Hailo; the module probably
   should not pin a kernel, but a line in the option description would save someone a long
   afternoon.
2. `boot.kernelModules = [ "hailo_pci" ]` is not strictly needed (the PCI modalias
   autoloads it), but it makes the ordering explicit, which matters because the firmware
   load happens at probe time.

Happy to open this as its own PR if that is easier to review than folding it into this one —
say which you prefer. I've also got the `pyhailort` bindings working on top of `hailort_4`
from this PR (details in the earlier comment on this PR).
