From: "chkno" <chkno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qemu-vm device name cleanup
Date: Sat, 04 Jul 2020 02:59:41 +0000
Message-ID: <92205.rc449732518@nixpkgs.nixlore.dev>
In-Reply-To: <92205.rc449718716@nixpkgs.nixlore.dev>
References: <92205@nixpkgs.nixlore.dev> <92205.rc449718716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92205#discussion_r449732518
X-GitHub-Login: chkno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
> @@ -542,25 +562,19 @@ in
>      ];
>  
>      virtualisation.qemu.drives = mkMerge [
> +      [{
> +        file = "$NIX_DISK_IMAGE";

My rationale for preferring this name to be nullable is to reduce the burden on anyone adding drives.  The only purpose of adding a name is so you can use it to look up the device-name later.  I figure most use cases won't care about the device name.
