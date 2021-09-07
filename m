From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vmware-guest: Use vmware-vmblock-fuse for drag-and-drop synchronization
Date: Tue, 07 Sep 2021 18:08:50 +0000
Message-ID: <131278.rc703726326@nixpkgs.nixlore.dev>
In-Reply-To: <131278.patch.95c13d91c910@nixpkgs.nixlore.dev>
References: <131278@nixpkgs.nixlore.dev> <131278.patch.95c13d91c910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131278#discussion_r703726326
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/vmware-guest.nix b/nixos/modules/virtualisation/vmware-guest.nix
> @@ -37,6 +37,23 @@ in
> [...]
>        };
>  
> +    # Mount the vmblock for drag-and-drop and copy-and-paste.
> +    systemd.mounts = [
> +      {
> +        description = "VMware vmblock fuse mount";
> +        documentation = [ "https://github.com/vmware/open-vm-tools/blob/master/open-vm-tools/vmblock-fuse/design.txt" ];
> +        before = [ "umounts.service" "vmware.service" ];

Why umounts.service
It should be umounts.target and it is added by default to before https://www.freedesktop.org/software/systemd/man/systemd.mount.html#Default%20Dependencies so there is no need to add it
