From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Add (aws) s3 as media backend for Mastodon
Date: Fri, 25 Nov 2022 23:27:16 +0000
Message-ID: <202901.rc1032709485@nixpkgs.nixlore.dev>
In-Reply-To: <202901@nixpkgs.nixlore.dev>
References: <202901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202901#discussion_r1032709485
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
> @@ -20,20 +20,26 @@ let
> [...]
> +    REDIS_PORT = toString(cfg.redis.port);
> +    S3_ENABLED= if (cfg.s3.bucket != null) then "true" else "false";
> +    S3_BUCKET= cfg.s3.bucket;
> +    S3_HOSTNAME= cfg.s3.hostname;
> +    S3_PROTOCOL= cfg.s3.protocol;
> +    S3_REGION= cfg.s3.region;
> +    SMTP_FROM_ADDRESS = cfg.smtp.fromAddress;
> +    SMTP_PORT = toString(cfg.smtp.port);

```suggestion
    SMTP_PORT = toString cfg.smtp.port;
```
