From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] xen: add 4.15 version
Date: Wed, 24 Nov 2021 23:54:12 +0000
Message-ID: <121513.rc756486702@nixpkgs.nixlore.dev>
In-Reply-To: <121513.rc748881809@nixpkgs.nixlore.dev>
References: <121513@nixpkgs.nixlore.dev> <121513.rc748881809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121513#discussion_r756486702
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/xen/4.15.nix b/pkgs/applications/virtualization/xen/4.15.nix
> @@ -0,0 +1,181 @@
> [...]
> +# qemu
> +, udev, pciutils, xorg, SDL, pixman, acl, glusterfs, spice-protocol, usbredir
> +, alsa-lib, glib, python3
> +, ... } @ args:
> +
> +assert withInternalSeabios -> !withSeabios;
> +assert withInternalOVMF -> !withOVMF;
> +assert !withLibHVM;

I think we want to keep Xen 4.10 for now probably but we can safely remove the option if it isn't working at all.
