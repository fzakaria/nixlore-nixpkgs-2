From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Add (aws) s3 as media backend for Mastodon
Date: Fri, 25 Nov 2022 23:27:08 +0000
Message-ID: <202901.rc1032709474@nixpkgs.nixlore.dev>
In-Reply-To: <202901@nixpkgs.nixlore.dev>
References: <202901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202901#discussion_r1032709474
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
> @@ -20,20 +20,26 @@ let
> [...]
>      ES_HOST = cfg.elasticsearch.host;
>      ES_PORT = toString(cfg.elasticsearch.port);
> +    LOCAL_DOMAIN = cfg.localDomain;
> +    PAPERCLIP_ROOT_PATH = "/var/lib/mastodon/public-system";
> +    PAPERCLIP_ROOT_URL = "/system";
> +    REDIS_HOST = cfg.redis.host;
> +    REDIS_PORT = toString(cfg.redis.port);
> +    S3_ENABLED= if (cfg.s3.bucket != null) then "true" else "false";

did you try to use ``toString (!cfg.s3.bucket)``
