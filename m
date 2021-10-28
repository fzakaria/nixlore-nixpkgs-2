From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/qemu-vm: Allow building a Nix store image instead of relying on 9p + more
Date: Thu, 28 Oct 2021 11:25:31 +0000
Message-ID: <140792.rc738293475@nixpkgs.nixlore.dev>
In-Reply-To: <140792.rc738257520@nixpkgs.nixlore.dev>
References: <140792@nixpkgs.nixlore.dev> <140792.rc738257520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140792#discussion_r738293475
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
> @@ -759,12 +798,21 @@ in
> [...]
>  
>      virtualisation.sharedDirectories = {
> -      nix-store = { source = "/nix/store"; target = "/nix/store"; };
> -      xchg      = { source = ''"$TMPDIR"/xchg''; target = "/tmp/xchg"; };
> -      shared    = { source = ''"''${SHARED_DIR:-$TMPDIR/xchg}"''; target = "/tmp/shared"; };
> +      nix-store = mkIf (!cfg.useNixStoreImage) {
> +        source = builtins.storeDir;
> +        target = "/nix/store";

Oh yeah, you're right. I guess the reasonable thing to do then is just un-hardcode all the values.
