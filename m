From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ipfs: add pinContentIDList option
Date: Wed, 24 Nov 2021 12:56:20 +0000
Message-ID: <147050.rc756039525@nixpkgs.nixlore.dev>
In-Reply-To: <147050.patch.a69183c464d3@nixpkgs.nixlore.dev>
References: <147050@nixpkgs.nixlore.dev> <147050.patch.a69183c464d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147050#discussion_r756039525
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/ipfs.nix b/nixos/modules/services/network-filesystems/ipfs.nix
> @@ -194,6 +194,12 @@ in
>          description = "Whether to use socket activation to start IPFS when needed.";
>        };
>  
> +      pinContentIDList = mkOption {
> +        type = types.nullOr (types.listOf types.str);
> +        default = null;

```suggestion
        type = with types; listOf str;
        default = [];
```
