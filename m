From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/node-red: add module
Date: Tue, 27 Jul 2021 12:29:49 +0000
Message-ID: <116578.rc677401212@nixpkgs.nixlore.dev>
In-Reply-To: <116578.rc610021592@nixpkgs.nixlore.dev>
References: <116578@nixpkgs.nixlore.dev> <116578.rc610021592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116578#discussion_r677401212
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/node-red.nix b/nixos/modules/services/web-apps/node-red.nix
> @@ -0,0 +1,79 @@
> [...]
> +      description = "Node-RED Service";
> +      wantedBy = [ "multi-user.target" ];
> +      after = [ "networking.target" ];
> +      serviceConfig = {
> +        DynamicUser = true;
> +        Environment = [
> +          "HOME=${cfg.userDir}"
> +        ];

A list cannot be overridden. If a sysadmin had good reason to they could write `systemd.services.node-red.environment.HOME = lib.mkForce "something-else";`.
