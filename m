From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qemu-vm: introduce `virtualisation.useDefaultPartitionTable`
Date: Tue, 27 Jun 2023 22:14:36 +0000
Message-ID: <228734.rc1244425267@nixpkgs.nixlore.dev>
In-Reply-To: <228734.patch.84966c085e2b@nixpkgs.nixlore.dev>
References: <228734@nixpkgs.nixlore.dev> <228734.patch.84966c085e2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228734#discussion_r1244425267
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
> @@ -855,6 +867,21 @@ in
> [...]
> +          { assertion = cfg.useDefaultFilesystems -> cfg.useDefaultPartitionTable;
> +            message =
> +              ''
> +                You cannot use a non-default partition table with the default filesystems.
> +              '';
> +          }
> +          {
> +            assertion = !cfg.useDefaultPartitionTable -> !cfg.useEFIBoot;

This is another reason why we shouldn't (always) read the efivars from the disk image or why they shouldn't even be created in the disk image.
