From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/device-tree: Add more options to the module
Date: Sun, 24 Sep 2023 17:01:20 +0000
Message-ID: <251898.rc1335217497@nixpkgs.nixlore.dev>
In-Reply-To: <251898.patch.8da771560c5d@nixpkgs.nixlore.dev>
References: <251898@nixpkgs.nixlore.dev> <251898.patch.8da771560c5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251898#discussion_r1335217497
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/device-tree.nix b/nixos/modules/hardware/device-tree.nix
> @@ -142,7 +250,7 @@ in
>            default = null;
>            example = "*rpi*.dtb";
>            description = lib.mdDoc ''
> -            Only include .dtb files matching glob expression.
> +            Only include .dtb files matching glob expression. Only used with {option}`hardware.deviceTree.dtbSource` option

Is this restriction needed?

I see that it won't be useful to configure a `filter` when using `dtsSource`, since only one `dtb` will be produced anyway. Here are some reasons to make `filter` work with it anyway:

- A future change could allow multiple `dtb` to be built from sources.
- Conditional application makes options more confusing.
- The default filter is `null` anyway.
