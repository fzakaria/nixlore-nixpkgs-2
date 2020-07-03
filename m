From: "chkno" <chkno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] qemu-vm: Fix useBootLoader, remove `/boot` read-only restriction
Date: Fri, 03 Jul 2020 18:51:52 +0000
Message-ID: <92122.rc449682094@nixpkgs.nixlore.dev>
In-Reply-To: <92122.patch.5b16d4c9ce16@nixpkgs.nixlore.dev>
References: <92122@nixpkgs.nixlore.dev> <92122.patch.5b16d4c9ce16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92122#discussion_r449682094
X-GitHub-Login: chkno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
> @@ -528,6 +567,8 @@ in
>  
>      virtualisation.qemu.drives = mkMerge [
>        (mkIf cfg.useBootLoader [
> +        # The order of this list determines the device names, see

I fixed this brittle order-determining-device-names thing as part of #72354.  Sorry that I didn't aggressively enough pursue reviewers to get that merged to make this change easier.  I've split out the cleanup and refactor parts into the separate PR #92205 that can hopefully be reviewed and merged faster.

I think it'd be great if we could have fewer "/dev/..." strings flying around in here, and just one `diskInterface == "scsi"
` test about device names.

Consider reviewing #92205?  (Rebasing this atop #92205 would be an excellent way to review #92205!)
