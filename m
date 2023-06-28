From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/searx: add configuration for redis and limiter settings
Date: Wed, 28 Jun 2023 19:21:18 +0000
Message-ID: <240325.rc1245664502@nixpkgs.nixlore.dev>
In-Reply-To: <240325.patch.0aa5adef62d9@nixpkgs.nixlore.dev>
References: <240325@nixpkgs.nixlore.dev> <240325.patch.0aa5adef62d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240325#discussion_r1245664502
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/searx.nix b/nixos/modules/services/networking/searx.nix
> @@ -206,6 +250,8 @@ in
>      services.searx.settings = {
>        # merge NixOS settings with defaults settings.yml
>        use_default_settings = mkDefault true;
> +      # set local redis URL if configured
> +      redis.url = lib.mkIf cfg.redisCreateLocally "redis://localhost:6379";

```suggestion
      redis.url = lib.mkIf cfg.redisCreateLocally "unix://${config.services.redis.servers.searx.unixSocket}";
```
