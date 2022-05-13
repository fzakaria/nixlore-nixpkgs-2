From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/mastodon: fix init db on remote postgresql
Date: Fri, 13 May 2022 12:28:22 +0000
Message-ID: <117126.rc872346067@nixpkgs.nixlore.dev>
In-Reply-To: <117126.patch.8e14bf10c2a6@nixpkgs.nixlore.dev>
References: <117126@nixpkgs.nixlore.dev> <117126.patch.8e14bf10c2a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117126#discussion_r872346067
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
> @@ -35,6 +36,7 @@ let
>  
>      TRUSTED_PROXY_IP = cfg.trustedProxy;
>    }
> +  // (if (cfg.database.host != "/run/postgresql" && cfg.database.port != null) then { DB_PORT = toString(cfg.database.port); } else {})

```suggestion
  // (if (cfg.database.host != "/run/postgresql" && cfg.database.port != null) then { DB_PORT = toString cfg.database.port; } else {})
```
