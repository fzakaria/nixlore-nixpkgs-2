From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/redis: add option and change access to directories
Date: Wed, 31 Mar 2021 11:26:17 +0000
Message-ID: <117456.rc604813710@nixpkgs.nixlore.dev>
In-Reply-To: <117456.patch.9d4aaf236627@nixpkgs.nixlore.dev>
References: <117456@nixpkgs.nixlore.dev> <117456.patch.9d4aaf236627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117456#discussion_r604813710
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/redis.nix b/nixos/modules/services/databases/redis.nix
> @@ -277,11 +283,18 @@ in
> [...]
> -        StateDirectory = "redis";
>          Type = "notify";
> +        # User and group
>          User = "redis";
>          Group = "redis";
> +        # Runtime directory and mode
> +        RuntimeDirectory = "redis";
> +        RuntimeDirectoryMode = "0750";

*Maybe* we want to make these directives conditional:
```
serviceConfig = mkMerge [
  { User = ...;
    Group = ...;
  }
  (mkIf (cfg.settings.dir == "/var/lib/redis") {
    StateDirectory = "redis";
    StateDirectoryMode = "0750";
  })
];
```
