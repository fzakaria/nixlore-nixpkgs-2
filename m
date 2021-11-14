From: "radhus" <radhus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] xen: add 4.15 version
Date: Sun, 14 Nov 2021 19:49:37 +0000
Message-ID: <121513.rc748899917@nixpkgs.nixlore.dev>
In-Reply-To: <121513.rc748881809@nixpkgs.nixlore.dev>
References: <121513@nixpkgs.nixlore.dev> <121513.rc748881809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121513#discussion_r748899917
X-GitHub-Login: radhus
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

I'm not sure if I can remove the option and still be backwards compatible and keep Xen 4.10 though. Personally I'll gladly remove Xen 4.10 completely, but not sure what that could break for others 😕
