From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/amazonImageZfs: init
Date: Thu, 17 Dec 2020 18:03:30 +0000
Message-ID: <106574.rc545293246@nixpkgs.nixlore.dev>
In-Reply-To: <106574.rc540345627@nixpkgs.nixlore.dev>
References: <106574@nixpkgs.nixlore.dev> <106574.rc540345627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106574#discussion_r545293246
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

Learning today that these should not be included in the image if ZFS is not enabled. They don't appear to cause problems, but it isn't necessary.
