From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/amazonImageZfs: init
Date: Fri, 20 Aug 2021 15:03:11 +0000
Message-ID: <106574.rc693017458@nixpkgs.nixlore.dev>
In-Reply-To: <106574.rc692559393@nixpkgs.nixlore.dev>
References: <106574@nixpkgs.nixlore.dev> <106574.rc692559393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106574#discussion_r693017458
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-zfs-image.nix b/nixos/lib/make-zfs-image.nix
> @@ -0,0 +1,340 @@
> [...]
> +    xattr = "sa";
> +  }
> +, # The name of the ZFS pool
> +  rootPoolName ? "tank"
> +
> +, # zpool properties
> +  rootPoolProperties ? {
> +    autoexpand = "on";

(AFAIK) The reason behind it is zfs, when it owns the whole disk doesn’t
really use a partition: it has a marker partition at the start and a
marker partition at the end of the disk.

In the partition case, zfs is constrained to the partition and is
leaving it up to the user to expand the partition containing zfs, as the
user may choose to not give it to ZFS.

Once the user expands the partition, calling zpool online -e expands the
vdev to use the whole partition. It doesn’t happen automatically
presumably because zed doesn’t get an event saying it’s partition grew,
whereas it can and does get an event saying the whole disk it is on is
now larger.

As far as I know this is all "works as intended" for ZFS. Where would you
expect it to be written down?
