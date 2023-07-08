From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/networkd: add networkd-global useDHCP option
Date: Sat, 08 Jul 2023 17:08:28 +0000
Message-ID: <242158.rc1257312821@nixpkgs.nixlore.dev>
In-Reply-To: <242158.rc1257311355@nixpkgs.nixlore.dev>
References: <242158@nixpkgs.nixlore.dev> <242158.rc1257311355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242158#discussion_r1257312821
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/systemd-networkd-dhcpserver.nix b/nixos/tests/systemd-networkd-dhcpserver.nix
> @@ -98,12 +103,40 @@ import ./make-test-python.nix ({pkgs, ...}: {
> [...]
> +      };
> +      # This is what we're testing here with client2, and as
> +      # per this option's description this test doesn't make sense
> +      # as this option is only meant to be used in the initrd, as
> +      # `boot.initrd.systemd.network.useDHCP`.
> +      #
> +      # Unfortunately, testing the initrd here would be quite messy,
> +      # so testing in stage2 will do:

Oh, it seems we already have ~this in nixos/tests/systemd-initrd-networkd.nix. Going to move there.
