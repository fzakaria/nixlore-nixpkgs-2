From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ipfs: add pinContentIDList option
Date: Wed, 24 Nov 2021 18:45:42 +0000
Message-ID: <147050.rc756345989@nixpkgs.nixlore.dev>
In-Reply-To: <147050.rc756045157@nixpkgs.nixlore.dev>
References: <147050@nixpkgs.nixlore.dev> <147050.rc756045157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147050#discussion_r756345989
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/ipfs.nix b/nixos/modules/services/network-filesystems/ipfs.nix
> @@ -236,7 +242,31 @@ in
> [...]
> +        cidPinList = lib.mkIf
> +          (builtins.isList cfg.pinContentIDList)
> +          (
> +            lib.concatStringsSep
> +              "\n"
> +              (
> +                map
> +                  (x: "ipfs pin add ${x} &")

Let's say you want to encode 100 CIDs to be pinned when IPFS starts up. That seems like a reasonable usage of this option.
