From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] qemu-vm: Fix useBootLoader, remove `/boot` read-only restriction
Date: Sat, 04 Jul 2020 01:28:43 +0000
Message-ID: <92122.rc449727262@nixpkgs.nixlore.dev>
In-Reply-To: <92122.rc449682094@nixpkgs.nixlore.dev>
References: <92122@nixpkgs.nixlore.dev> <92122.rc449682094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92122#discussion_r449727262
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
> @@ -528,6 +567,8 @@ in
>  
>      virtualisation.qemu.drives = mkMerge [
>        (mkIf cfg.useBootLoader [
> +        # The order of this list determines the device names, see

@chkno With https://github.com/NixOS/nixpkgs/pull/92205#discussion_r449724491 fixed, this PR rebased on top of yours passes the VM based test I wrote for #85895.

So this is all looking very good, thanks!
