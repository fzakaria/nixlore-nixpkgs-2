From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qemu-vm device name cleanup
Date: Sat, 04 Jul 2020 00:44:13 +0000
Message-ID: <92205.rc449724491@nixpkgs.nixlore.dev>
In-Reply-To: <92205.rc449724177@nixpkgs.nixlore.dev>
References: <92205@nixpkgs.nixlore.dev> <92205.rc449724177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92205#discussion_r449724491
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
> @@ -608,7 +622,7 @@ in
>            };
>        } // optionalAttrs cfg.useBootLoader
>        { "/boot" =
> -          { device = "/dev/vdb2";
> +          { device = lookupDriveDeviceName "boot" cfg.qemu.drives;

So that commit should change it to this instead:

```
{ device = "${lookupDriveDeviceName "boot" cfg.qemu.drives}2"; # 2 for e.g. `vdb2`, as created in `bootDisk`
```
