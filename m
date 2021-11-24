From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ipfs: add pinContentIDList option
Date: Wed, 24 Nov 2021 12:55:27 +0000
Message-ID: <147050.rc756038641@nixpkgs.nixlore.dev>
In-Reply-To: <147050.patch.a69183c464d3@nixpkgs.nixlore.dev>
References: <147050@nixpkgs.nixlore.dev> <147050.patch.a69183c464d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147050#discussion_r756038641
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/ipfs.nix b/nixos/modules/services/network-filesystems/ipfs.nix
> @@ -236,7 +242,31 @@ in
>  
>      systemd.packages = [ cfg.package ];
>  
> -    systemd.services.ipfs = {
> +    systemd.services.ipfs =

Given this uses `systemd` sockets I'm pretty sure the answer is "no"... but I'll ask anyways, to be sure: will users be annoyed that every time they add an entry to `pinContentIDList` it restarts their service?
