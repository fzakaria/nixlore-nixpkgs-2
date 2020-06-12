From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add socket-based IPFS support
Date: Fri, 12 Jun 2020 18:40:33 +0000
Message-ID: <90157.rc439584809@nixpkgs.nixlore.dev>
In-Reply-To: <90157.patch.2c2f6c0b381a@nixpkgs.nixlore.dev>
References: <90157@nixpkgs.nixlore.dev> <90157.patch.2c2f6c0b381a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90157#discussion_r439584809
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/ipfs.nix b/nixos/modules/services/network-filesystems/ipfs.nix
> @@ -199,13 +137,21 @@ in {
>          example = 64*1024;
>        };
>  
> +      startWhenNeeded = mkOption {
> +        type = types.bool;
> +        default = false;
> +        description = "Whether to use socket activation to strt IPFS when needed.";

```suggestion
        description = "Whether to use socket activation to start IPFS when needed.";
```

I also assume once our `switch-to-configuration` logic becomes a bit smarter w.r.t. handling `.socket` files, we could also do this by default.
