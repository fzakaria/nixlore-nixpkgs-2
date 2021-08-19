From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/amazonImageZfs: init
Date: Thu, 19 Aug 2021 20:49:04 +0000
Message-ID: <106574.rc692477055@nixpkgs.nixlore.dev>
In-Reply-To: <106574.patch.bd38b059eae0@nixpkgs.nixlore.dev>
References: <106574@nixpkgs.nixlore.dev> <106574.patch.bd38b059eae0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106574#discussion_r692477055
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/maintainers/scripts/ec2/amazon-image-zfs.nix b/nixos/maintainers/scripts/ec2/amazon-image-zfs.nix
> @@ -0,0 +1,13 @@
> [...]
> +  ec2.zfs = {
> +    enable = true;
> +    datasets = {
> +      "tank/system/root".mount = "/";
> +      "tank/system/var".mount = "/var";
> +      "tank/local/nix".mount = "/nix";
> +      "tank/user/home".mount = "/home";
> +      "boot/boot".mount = "/boot";

Should there be some form of documentation about the dataset names?

Note that I'm still not familiar with ZFS usage. Maybe it's the only way to do things and totally self-evident.
