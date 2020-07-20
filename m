From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitlab: Make redis URL configurable
Date: Mon, 20 Jul 2020 22:33:49 +0000
Message-ID: <93423.rc457729197@nixpkgs.nixlore.dev>
In-Reply-To: <93423.rc457716781@nixpkgs.nixlore.dev>
References: <93423@nixpkgs.nixlore.dev> <93423.rc457716781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93423#discussion_r457729197
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitlab.nix b/nixos/modules/services/misc/gitlab.nix
> @@ -311,6 +311,12 @@ in {
>          description = "Extra configuration in config/database.yml.";
>        };
>  
> +      redisUrl = mkOption {
> +        type = types.str;
> +        default = "redis://localhost:6379/";
> +        description = "Redis URL for all GitLab services except gitlab-shell";

Well for shell it's `redis.socket = "/run/redis/gitlab.sock"` (for unix) because who needs unified ways to specify a connection anyway.

Idk about changing the default, we don't use the upstream redis module and hence I have no idea if the upstream module even creates a socket. Changing that would probably break some setups.
