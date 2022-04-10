From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos: shellhub-agent: support more options
Date: Sun, 10 Apr 2022 09:40:53 +0000
Message-ID: <167775.rc846749560@nixpkgs.nixlore.dev>
In-Reply-To: <167775.patch.fcb69a858359@nixpkgs.nixlore.dev>
References: <167775@nixpkgs.nixlore.dev> <167775.patch.fcb69a858359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167775#discussion_r846749560
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/shellhub-agent.nix b/nixos/modules/services/networking/shellhub-agent.nix
> @@ -74,9 +79,13 @@ in {
> [...]
> -      environment.PRIVATE_KEY = cfg.privateKey;
> -      environment.TENANT_ID = cfg.tenantId;
> +      environment = {
> +        SHELLHUB_SERVER_ADDRESS = cfg.server;
> +        SHELLHUB_PRIVATE_KEY = cfg.privateKey;
> +        SHELLHUB_TENANT_ID = cfg.tenantId;
> +        SHELLHUB_KEEPALIVE_INTERVAL = toString cfg.keepAliveInterval;
> +        SHELLHUB_PREFERRED_HOSTNAME = cfg.preferredHostname;

Considering the name isn't this option optional? If so, maybe consider setting this value to default for `null` and using `lib.mkIf (cfg.preferredHostname != null) cfg.preferredHostname` here instead.
