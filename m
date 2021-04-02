From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/redis: add option and change access to directories
Date: Fri, 02 Apr 2021 09:17:13 +0000
Message-ID: <117456.rc606152949@nixpkgs.nixlore.dev>
In-Reply-To: <117456.rc604811782@nixpkgs.nixlore.dev>
References: <117456@nixpkgs.nixlore.dev> <117456.rc604811782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117456#discussion_r606152949
X-GitHub-Login: Mic92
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

I also can see from this explanation why should have `RuntimeDirectoryMode = "0750";` so that /run/redis is group-readable. However this does not apply to `StateDirectoryMode = "0750";` as this changes permissions to `/var/lib/redis`. I don't think it needs to be readable to the redis group. It only needs to be accessible to the redis daemon to snapshot its in-memory state.
