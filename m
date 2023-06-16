From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/zfs: assert that pool names are not empty
Date: Fri, 16 Jun 2023 01:42:51 +0000
Message-ID: <238021.rc1231693304@nixpkgs.nixlore.dev>
In-Reply-To: <238021.patch.86ecee627a82@nixpkgs.nixlore.dev>
References: <238021@nixpkgs.nixlore.dev> <238021.patch.86ecee627a82@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238021#discussion_r1231693304
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
> @@ -523,6 +523,15 @@ in
> [...]
>          }
> +        {
> +          assertion = !(elem "" allPools);
> +          message = ''
> +            Automatic pool detection found an empty pool name, which can't be used.
> +            Hint: for `fileSystems` entries with `fsType = zfs`, the `device` attribute
> +            should be a zfs dataset name, like `device = "pool/data/set"`.
> +            This error can be triggered by using an absolute path, such as `"/dev/disks/..."`.

not that it matters, but `/dev/disk`, not `/dev/disks`
