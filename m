From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/amazonImageZfs: init
Date: Thu, 10 Dec 2020 17:10:22 +0000
Message-ID: <106574.rc540345627@nixpkgs.nixlore.dev>
In-Reply-To: <106574.patch.bd38b059eae0@nixpkgs.nixlore.dev>
References: <106574@nixpkgs.nixlore.dev> <106574.patch.bd38b059eae0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106574#discussion_r540345627
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/amazon-image.nix b/nixos/modules/virtualisation/amazon-image.nix
> @@ -66,6 +68,32 @@ in
> [...]
> +          set -x
> +          for pool in $(zpool list -H | awk '{print $1}'); do
> +            for vdev in $(zpool list -vLPH "$pool" | awk '($1 ~ "^/dev" && $10 = "ONLINE") {print $1;}'); do
> +              zpool online -e "$pool" "$vdev";
> +            done
> +          done
> +        )
> +      '')

These two bits are a bit weird. To resize the disk on startup we need to manually grow the partitions and then `zpool online -e` the devices. The second part wouldn't be necessary if our ZFS's Zed properly handled autoexpand, but for some reason I did not see that working and manually implemented it.
