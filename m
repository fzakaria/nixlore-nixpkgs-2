From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] NixOS EC2 AMI: Support IMDSv2
Date: Wed, 18 Nov 2020 23:45:45 +0000
Message-ID: <104193.rc526497390@nixpkgs.nixlore.dev>
In-Reply-To: <104193.rc526472805@nixpkgs.nixlore.dev>
References: <104193@nixpkgs.nixlore.dev> <104193.rc526472805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104193#discussion_r526497390
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/ec2-metadata-fetcher.nix b/nixos/modules/virtualisation/ec2-metadata-fetcher.nix
> @@ -1,23 +1,58 @@
> [...]
> +{ curl, targetRoot, wgetExtraOptions }:
> +# Note: be very cautious about dependencies, each dependency grows
> +# the closure of the initrd. Ideally we would not even require curl,
> +# but there is no reasonable way to send an HTTP PUT request without
> +# it. Note: do not be fooled: the wget referenced in this script
> +# is busybox's wget, not the fully featured one with --method support.
> +#
> +# Make sure that every package you depend on here is already listed as

1.4G. It is already built on every evaluation, this just makes it a blocker. This change grew the initrd by about 18M.
