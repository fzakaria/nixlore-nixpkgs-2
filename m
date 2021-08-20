From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/amazonImageZfs: init
Date: Fri, 20 Aug 2021 00:29:09 +0000
Message-ID: <106574.rc692575887@nixpkgs.nixlore.dev>
In-Reply-To: <106574.patch.71b3d1818197@nixpkgs.nixlore.dev>
References: <106574@nixpkgs.nixlore.dev> <106574.patch.71b3d1818197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106574#discussion_r692575887
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/maintainers/scripts/ec2/amazon-image.nix b/nixos/maintainers/scripts/ec2/amazon-image.nix
> @@ -72,24 +65,86 @@ in {
> [...]
> +
> +      bootSize = 1000; # 1G is the minimum EBS volume
> +      bootPoolProperties = {
> +        ashift = 12;
> +      };
> +
> +      rootSize = cfg.sizeMB;
> +      rootPoolProperties = {

I think this is overriding the "autoexpand=on" default from `make-zfs-image.nix` which may explain why that setting was not present in the live system.

When the `zpool online -e" double-for loop ran in postDeviceCommands, the property was not set.
