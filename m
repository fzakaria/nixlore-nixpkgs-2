From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qemu-vm: introduce `virtualisation.useDefaultPartitionTable`
Date: Wed, 28 Jun 2023 11:56:33 +0000
Message-ID: <228734.rc1245102733@nixpkgs.nixlore.dev>
In-Reply-To: <228734.rc1244425267@nixpkgs.nixlore.dev>
References: <228734@nixpkgs.nixlore.dev> <228734.rc1244425267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228734#discussion_r1245102733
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

I think long term it might make sense to build the disk image just-in-time before starting QEMU. This enables us to compose options more easily without worrying about how they relate to each other and avoids a large derivation which needs to be cached.

Short term, we should probably add an option so we don't have to always pull in the huge disk image because of how the options depend on each other.
