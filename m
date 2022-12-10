From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/zfs: Ensure pool has datasets to decrypt
Date: Sat, 10 Dec 2022 03:11:55 +0000
Message-ID: <203171.rc1044953151@nixpkgs.nixlore.dev>
In-Reply-To: <203171.patch.51809df3028a@nixpkgs.nixlore.dev>
References: <203171@nixpkgs.nixlore.dev> <203171.patch.51809df3028a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203171#discussion_r1044953151
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/zfs.nix b/nixos/tests/zfs.nix
> @@ -24,96 +24,144 @@ let
> [...]
> +          systemd.services.zfs-import-forcepool.wantedBy = lib.mkVMOverride ["forcepool.mount"];
> +          systemd.targets.zfs.wantedBy = lib.mkVMOverride [];
> +          boot.zfs.forceImportAll = true;
> +          virtualisation.fileSystems."/forcepool" = {
>              device = "forcepool";
>              fsType = "zfs";
> -            options = [ "noauto" ];
> +            options = ["noauto"];

Maybe consider undoing this change, to keep the diff focused? Probably a nit.
