From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixosTests.virtualbox: Port to python
Date: Sun, 16 Aug 2020 00:44:56 +0000
Message-ID: <94858.rc471048973@nixpkgs.nixlore.dev>
In-Reply-To: <94858.patch.5f5c990ea068@nixpkgs.nixlore.dev>
References: <94858@nixpkgs.nixlore.dev> <94858.patch.5f5c990ea068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94858#discussion_r471048973
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/virtualbox.nix b/nixos/tests/virtualbox.nix
> @@ -314,10 +323,10 @@ let
> [...]
>        -lf /run/dhcp.leases \
>        -pf /run/dhclient.pid \
> -      -v eth0 eth1
> +      -v enp0s3 enp0s8
>  
>      otherIP="$(${pkgs.netcat}/bin/nc -l 1234 || :)"
> -    ${pkgs.iputils}/bin/ping -I eth1 -c1 "$otherIP"
> +    ${pkgs.iputils}/bin/ping -I enp0s8 -c1 "$otherIP"

Same as [above](https://github.com/NixOS/nixpkgs/pull/94858/files#r471048930).
