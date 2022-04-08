From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos: shellhub-agent: support more options
Date: Fri, 08 Apr 2022 12:20:34 +0000
Message-ID: <167775.rc846055184@nixpkgs.nixlore.dev>
In-Reply-To: <167775.patch.fcb69a858359@nixpkgs.nixlore.dev>
References: <167775@nixpkgs.nixlore.dev> <167775.patch.fcb69a858359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167775#discussion_r846055184
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/shellhub-agent.nix b/nixos/modules/services/networking/shellhub-agent.nix
> @@ -74,9 +89,11 @@ in {
> [...]
> -      environment.SERVER_ADDRESS = cfg.server;
> -      environment.PRIVATE_KEY = cfg.privateKey;
> -      environment.TENANT_ID = cfg.tenantId;
> +      environment.SHELLHUB_SERVER_ADDRESS = cfg.server;
> +      environment.SHELLHUB_PRIVATE_KEY = cfg.privateKey;
> +      environment.SHELLHUB_TENANT_ID = cfg.tenantId;
> +      environment.SHELLHUB_PREFERRED_HOSTNAME = cfg.preferredHostname;
> +      environment.SHELLHUB_KEEPALIVE_INTERVAL = toString cfg.keepAliveInterval;

```suggestion
      environment = {
        SHELLHUB_SERVER_ADDRESS = cfg.server;
        SHELLHUB_PRIVATE_KEY = cfg.privateKey;
        SHELLHUB_TENANT_ID = cfg.tenantId;
        SHELLHUB_PREFERRED_HOSTNAME = cfg.preferredHostname;
        SHELLHUB_KEEPALIVE_INTERVAL = toString cfg.keepAliveInterval;
      };
```
We could reduce repetition of environment if you like.
