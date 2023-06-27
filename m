From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qemu-vm: introduce `virtualisation.useDefaultPartitionTable`
Date: Tue, 27 Jun 2023 22:14:38 +0000
Message-ID: <228734.rc1244425290@nixpkgs.nixlore.dev>
In-Reply-To: <228734.patch.84966c085e2b@nixpkgs.nixlore.dev>
References: <228734@nixpkgs.nixlore.dev> <228734.patch.84966c085e2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228734#discussion_r1244425290
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
> @@ -802,13 +799,28 @@ in
> [...]
>              testing. Swap devices and LUKS will be disabled.
>  
>              If disabled, a root filesystem has to be specified and
>              formatted (for example in the initial ramdisk).
>            '';
> +        };
> +
> +    virtualisation.useDefaultPartitionTable =

I think it would be more elegant to add an `partitionTableLayout` option which has a default value. That would make the module more composable.
