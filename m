From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ipfs: default to not listen on the local network
Date: Wed, 08 Sep 2021 09:18:25 +0000
Message-ID: <137070.rc704221616@nixpkgs.nixlore.dev>
In-Reply-To: <137070.patch.9dadc9a4137d@nixpkgs.nixlore.dev>
References: <137070@nixpkgs.nixlore.dev> <137070.patch.9dadc9a4137d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137070#discussion_r704221616
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/ipfs.nix b/nixos/modules/services/network-filesystems/ipfs.nix
> @@ -142,6 +142,35 @@ in
> [...]
> +          "203.0.113.0/24"
> +          "240.0.0.0/4"
> +          "100::/64"
> +          "2001:2::/48"
> +          "2001:db8::/32"
> +          "fc00::/7"
> +          "fe80::/10"
> +        ];

I think this is the wrong format. You should use the list from https://github.com/ipfs/go-ipfs-config/blob/a412831517bb5ce3672af95e0b63c3633218e80e/profile.go#L24-L44. This is also the list that IPFS itself puts in the config file when executing `ipfs config profile apply server`.
