From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/amazonImageZfs: init
Date: Thu, 19 Aug 2021 20:21:16 +0000
Message-ID: <106574.rc692456596@nixpkgs.nixlore.dev>
In-Reply-To: <106574.rc692443280@nixpkgs.nixlore.dev>
References: <106574@nixpkgs.nixlore.dev> <106574.rc692443280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106574#discussion_r692456596
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/maintainers/scripts/ec2/amazon-image.nix b/nixos/maintainers/scripts/ec2/amazon-image.nix
> @@ -72,24 +65,86 @@ in {
> [...]
> +      inherit (cfg) contents format name;
> +      pkgs = import ../../../.. { inherit (pkgs) system; }; # ensure we use the regular qemu-kvm package
> +
> +      includeChannel = true;
> +
> +      bootSize = 1000; # 1G is the minimum EBS volume
> +      bootPoolProperties = {
> +        ashift = 12;

Amazon's disks perform best with an ashift of 12.
