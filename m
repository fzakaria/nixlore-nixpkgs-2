From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] qemu-vm: remove bootDisk, refactor using make-disk-image with better EFI support
Date: Fri, 02 Dec 2022 19:23:00 +0000
Message-ID: <203641.rc1038458067@nixpkgs.nixlore.dev>
In-Reply-To: <203641.patch.98fba754a322@nixpkgs.nixlore.dev>
References: <203641@nixpkgs.nixlore.dev> <203641.patch.98fba754a322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203641#discussion_r1038458067
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
> @@ -979,23 +994,14 @@ in
>          file = ''"$NIX_DISK_IMAGE"'';
>          driveExtraOpts.cache = "writeback";
>          driveExtraOpts.werror = "report";
> +        deviceExtraOpts.bootindex = mkIf cfg.useBootLoader "1";

Shouldn't this always be bootindex=1 ?
