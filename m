From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/redis: enable multiple instances of redis-server
Date: Thu, 09 Dec 2021 13:58:59 +0000
Message-ID: <142635.rc765813844@nixpkgs.nixlore.dev>
In-Reply-To: <142635.rc765775327@nixpkgs.nixlore.dev>
References: <142635@nixpkgs.nixlore.dev> <142635.rc765775327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142635#discussion_r765813844
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/redis.nix b/nixos/modules/services/databases/redis.nix
> @@ -25,202 +26,261 @@ in {
>      (mkRemovedOptionModule [ "services" "redis" "appendOnlyFilename" ] "This option was never used.")
>      (mkRemovedOptionModule [ "services" "redis" "pidFile" ] "This option was removed.")
>      (mkRemovedOptionModule [ "services" "redis" "extraConfig" ] "Use services.redis.settings instead.")

Thanks, I forgot to change this old one. Note that it should be `services.redis.servers.*.settings` (there is a `servers` component because some options are global to all servers: `package` and `vmOverCommit`)
