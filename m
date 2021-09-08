From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ipfs: default to not listen on the local network
Date: Wed, 08 Sep 2021 14:21:32 +0000
Message-ID: <137070.rc704468599@nixpkgs.nixlore.dev>
In-Reply-To: <137070.patch.9dadc9a4137d@nixpkgs.nixlore.dev>
References: <137070@nixpkgs.nixlore.dev> <137070.patch.9dadc9a4137d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137070#discussion_r704468599
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/ipfs.nix b/nixos/modules/services/network-filesystems/ipfs.nix
> @@ -142,6 +142,35 @@ in
>          description = "If set to true, the repo won't be initialized with help files";

It sounds like the real solution here is just to set the "server" profile which filters these local IPs by default IIUC. I'm not completely opposed to making server the default but I don't think we should be applying this blacklist by default just because some hosting providers get grumpy.
