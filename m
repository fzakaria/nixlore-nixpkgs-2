From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ipfs: default to not listen on the local network
Date: Wed, 08 Sep 2021 08:59:46 +0000
Message-ID: <137070.rc704197944@nixpkgs.nixlore.dev>
In-Reply-To: <137070.patch.9dadc9a4137d@nixpkgs.nixlore.dev>
References: <137070@nixpkgs.nixlore.dev> <137070.patch.9dadc9a4137d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137070#discussion_r704197944
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/ipfs.nix b/nixos/modules/services/network-filesystems/ipfs.nix
> @@ -142,6 +142,35 @@ in
> [...]
> +          "fe80::/10"
> +        ];
> +        description = ''
> +          An array of addresses (multiaddr netmasks) to not dial.
> +          By default, IPFS nodesadvertise all addresses, even internal ones.
> +          This makes it easier for nodes onthe same network to reach each other.
> +          Unfortunately, this means that an IPFSnode will try to connect to one or more private IP addresses whenever dialinganother node, even if this other node is on a different network.
> +          This maytrigger netscan alerts on some hosting providers or cause strain in some setups.

```suggestion
          An array of addresses (multiaddr netmasks) to not dial.
          By default, IPFS nodes advertise all addresses, even internal ones.
          This makes it easier for nodes on the same network to reach each other.
          Unfortunately, this means that an IPFS node will try to connect to one or more private IP addresses whenever dialing another node, even if this other node is on a different network.
          This may trigger netscan alerts on some hosting providers or cause strain in some setups.
```
