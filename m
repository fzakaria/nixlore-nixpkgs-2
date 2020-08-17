From: "liff" <liff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixosTests.virtualbox: Port to python
Date: Mon, 17 Aug 2020 11:22:58 +0000
Message-ID: <94858.rc471412908@nixpkgs.nixlore.dev>
In-Reply-To: <94858.rc471048930@nixpkgs.nixlore.dev>
References: <94858@nixpkgs.nixlore.dev> <94858.rc471048930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94858#discussion_r471412908
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/virtualbox.nix b/nixos/tests/virtualbox.nix
> @@ -314,10 +323,10 @@ let
>      ${pkgs.dhcp}/bin/dhclient \
>        -lf /run/dhcp.leases \
>        -pf /run/dhclient.pid \
> -      -v eth0 eth1
> +      -v enp0s3 enp0s8

Stage 1 runs udev, which renames the interfaces, so it seems something has changed along the way.

However, I realized this can be changed to just `networking.usePredictableInterfaceNames = false` in `testVMConfig` above. I’ll go ahead and do that.
