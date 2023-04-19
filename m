From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/qemu-vm: refactor bootDisk using make-disk-image
Date: Wed, 19 Apr 2023 23:47:51 +0000
Message-ID: <207039.rc1171950020@nixpkgs.nixlore.dev>
In-Reply-To: <207039.rc1171936901@nixpkgs.nixlore.dev>
References: <207039@nixpkgs.nixlore.dev> <207039.rc1171936901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207039#discussion_r1171950020
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
> @@ -200,95 +215,21 @@ let
> [...]
> +  # a boot partition and root partition.
> +  systemImage = import ../../lib/make-disk-image.nix {
> +    inherit pkgs config lib;
> +    additionalPaths = [ regInfo ];
> +    format = "qcow2";
> +    onlyNixStore = false;
> +    partitionTableType = selectPartitionTableLayout { inherit (cfg) useDefaultFilesystems useEFIBoot; };
> +    installBootLoader = cfg.useBootLoader && cfg.useDefaultFilesystems;

Commented
