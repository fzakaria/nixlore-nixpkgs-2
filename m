From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] crystal: 0.36 -> 0.36.1
Date: Thu, 11 Feb 2021 20:22:52 +0000
Message-ID: <112710.rc574802027@nixpkgs.nixlore.dev>
In-Reply-To: <112710.patch.24a08f294ef4@nixpkgs.nixlore.dev>
References: <112710@nixpkgs.nixlore.dev> <112710.patch.24a08f294ef4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112710#discussion_r574802027
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/shards/default.nix b/pkgs/development/tools/build-managers/shards/default.nix
> @@ -36,17 +36,18 @@ let
> [...]
> +  shards_0_13 = generic {
>      version = "0.12.0";
>      sha256 = "0dginczw1gc5qlb9k4b6ldxzqz8n97jrrnjvj3mm9wcdbc9j6h3c";
> -    crystal = crystal_0_35;
> +    crystal = crystal_0_36;
>    };
>  
> -  shards = shards_0_12;

Why drop 0.12 and leave 0.11?

A quick `rg` shows no usage of either but if the intention of version splitting was to keep the most recent ones I think it would be better to drop 0.11 if any.

```
rg shards_0
pkgs/development/tools/build-managers/shards/default.nix
39:  shards_0_11 = generic {
45:  shards_0_12 = generic {
51:  shards = shards_0_12;

pkgs/top-level/all-packages.nix
12751:    shards_0_11
12752:    shards_0_12
```
