From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qemu-vm: use cfg.host.pkgs
Date: Fri, 23 Jun 2023 20:40:49 +0000
Message-ID: <238596.rc1240364513@nixpkgs.nixlore.dev>
In-Reply-To: <238596.patch.f6b37ddaf2e4@nixpkgs.nixlore.dev>
References: <238596@nixpkgs.nixlore.dev> <238596.patch.f6b37ddaf2e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238596#discussion_r1240364513
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
> @@ -97,7 +97,7 @@ let
>          local size=$2
>          local temp=$(mktemp)
>          ${qemu}/bin/qemu-img create -f raw "$temp" "$size"
> -        ${pkgs.e2fsprogs}/bin/mkfs.ext4 -L ${rootFilesystemLabel} "$temp"
> +        ${cfg.host.pkgs.e2fsprogs}/bin/mkfs.ext4 -L ${rootFilesystemLabel} "$temp"

If we use `cfg.host.pkgs` this often, perhaps a little `let hostPkgs = cfg.host.pkgs; in` would be cleaner.
