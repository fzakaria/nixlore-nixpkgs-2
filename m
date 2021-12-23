From: "ilian" <ilian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] oci-image: init scripts to build and upload image
Date: Thu, 23 Dec 2021 09:44:33 +0000
Message-ID: <119856.rc774446604@nixpkgs.nixlore.dev>
In-Reply-To: <119856.rc774331711@nixpkgs.nixlore.dev>
References: <119856@nixpkgs.nixlore.dev> <119856.rc774331711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119856#discussion_r774446604
X-GitHub-Login: ilian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/oci-common.nix b/nixos/modules/virtualisation/oci-common.nix
> @@ -0,0 +1,57 @@
> +{ config, lib, pkgs, ... }:
> +
> +let
> +  cfg = config.oci;
> +in
> +{
> +  imports = [ ../profiles/qemu-guest.nix ];

The profile contains the necessary kernel modules for several QEMU/VirtIO devices. Running `lspci` on my instance running on OCI confirms that there are several emulated VirtIO devices present:
```
00:00.0 Host bridge: Red Hat, Inc. QEMU PCIe Host bridge
00:01.0 Display controller: Red Hat, Inc. Virtio GPU (rev 01)
00:02.0 USB controller: Red Hat, Inc. QEMU XHCI Host Controller (rev 01)
00:03.0 Ethernet controller: Red Hat, Inc. Virtio network device
00:10.0 PCI bridge: Red Hat, Inc. QEMU PCIe Root port
...
18:00.0 SCSI storage controller: Red Hat, Inc. Virtio SCSI (rev 01)
```
