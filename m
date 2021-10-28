From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/qemu-vm: Allow building a Nix store image instead of relying on 9p + more
Date: Thu, 28 Oct 2021 08:27:16 +0000
Message-ID: <140792.rc738155163@nixpkgs.nixlore.dev>
In-Reply-To: <140792.rc737449576@nixpkgs.nixlore.dev>
References: <140792@nixpkgs.nixlore.dev> <140792.rc737449576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140792#discussion_r738155163
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
> @@ -759,12 +796,21 @@ in
> [...]
>  
>      virtualisation.sharedDirectories = {
> -      nix-store = { source = "/nix/store"; target = "/nix/store"; };
> -      xchg      = { source = ''"$TMPDIR"/xchg''; target = "/tmp/xchg"; };
> -      shared    = { source = ''"''${SHARED_DIR:-$TMPDIR/xchg}"''; target = "/tmp/shared"; };
> +      nix-store = mkIf (!cfg.useNixStoreImage) {
> +        source = "/nix/store";
> +        target = "/nix/store";

I changed the source, but not the target, since that's hardcoded in other places in the file, and unless we propagate the host's Nix configuration, I guess it wouldn't actually apply.
