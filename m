From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixosTests.virtualbox: Port to python
Date: Sun, 16 Aug 2020 00:44:26 +0000
Message-ID: <94858.rc471048930@nixpkgs.nixlore.dev>
In-Reply-To: <94858.patch.5f5c990ea068@nixpkgs.nixlore.dev>
References: <94858@nixpkgs.nixlore.dev> <94858.patch.5f5c990ea068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94858#discussion_r471048930
X-GitHub-Login: aszlig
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

Note that this should be inside the guest without `systemd`, so there shouldn't be predictable interface names. Did you actually test this?
