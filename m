From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/redis: add option and change access to directories
Date: Wed, 31 Mar 2021 12:58:03 +0000
Message-ID: <117456.rc604873366@nixpkgs.nixlore.dev>
In-Reply-To: <117456.rc604811782@nixpkgs.nixlore.dev>
References: <117456@nixpkgs.nixlore.dev> <117456.rc604811782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117456#discussion_r604873366
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/redis.nix b/nixos/modules/services/databases/redis.nix
> @@ -277,11 +283,18 @@ in
> [...]
>          User = "redis";
>          Group = "redis";
> +        # Runtime directory and mode
> +        RuntimeDirectory = "redis";
> +        RuntimeDirectoryMode = "0750";
> +        # State directory and mode
> +        StateDirectory = "redis";
> +        StateDirectoryMode = "0750";

This configuration from `mastodon` service - https://github.com/NixOS/nixpkgs/pull/117501/files#diff-157b1ef68573bbec951d6e551513a555e2d1ca7a161a68f1978b11d39a0bef1eR556-R559
