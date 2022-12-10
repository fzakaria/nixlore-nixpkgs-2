From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/zfs: Ensure pool has datasets to decrypt
Date: Sat, 10 Dec 2022 13:28:10 +0000
Message-ID: <203171.rc1045085684@nixpkgs.nixlore.dev>
In-Reply-To: <203171.rc1044953151@nixpkgs.nixlore.dev>
References: <203171@nixpkgs.nixlore.dev> <203171.rc1044953151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203171#discussion_r1045085684
X-GitHub-Login: ElvishJerricco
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

I ended up just changing all the lists in the diff to have the spaces. That way I could undo this change and still have everything using consistent style.
