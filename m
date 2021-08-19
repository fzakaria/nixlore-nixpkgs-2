From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/amazonImageZfs: init
Date: Thu, 19 Aug 2021 23:35:58 +0000
Message-ID: <106574.rc692558498@nixpkgs.nixlore.dev>
In-Reply-To: <106574.rc692477055@nixpkgs.nixlore.dev>
References: <106574@nixpkgs.nixlore.dev> <106574.rc692477055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106574#discussion_r692558498
X-GitHub-Login: tomberek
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

At the very least I'd expect `/nix` to be in its own pool. `/home` and `/var` are fairly standard to pull out as well. I'd say this scheme is expected and useful.
