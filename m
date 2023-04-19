From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/qemu-vm: refactor bootDisk using make-disk-image
Date: Wed, 19 Apr 2023 23:19:39 +0000
Message-ID: <207039.rc1171936901@nixpkgs.nixlore.dev>
In-Reply-To: <207039.patch.614b83a3285c@nixpkgs.nixlore.dev>
References: <207039@nixpkgs.nixlore.dev> <207039.patch.614b83a3285c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207039#discussion_r1171936901
X-GitHub-Login: nikstur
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

Why is the condition AND `cfg.useDefaultFilesystems`? This might deserve a comment.
