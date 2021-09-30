From: "stackshadow" <stackshadow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] code-server: init code-server-module
Date: Thu, 30 Sep 2021 18:22:02 +0000
Message-ID: <135601.rc719653892@nixpkgs.nixlore.dev>
In-Reply-To: <135601.rc716177850@nixpkgs.nixlore.dev>
References: <135601@nixpkgs.nixlore.dev> <135601.rc716177850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135601#discussion_r719653892
X-GitHub-Login: stackshadow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/code-server.nix b/nixos/modules/services/web-apps/code-server.nix
> @@ -0,0 +1,130 @@
> [...]
> +      wantedBy = [ "multi-user.target" ];
> +      after = [ "network-online.target" ];
> +      path = cfg.extraPackages;
> +      environment = {
> +        HASHED_PASSWORD = cfg.hashedPassword;
> +      } // cfg.extraEnvironment;
> +      serviceConfig = {
> +        ExecStart = "${cfg.package}/bin/code-server --disable-telemetry --bind-addr ${cfg.host}:${toString cfg.port} --auth ${cfg.auth}";

Done, thanks for the idea :+1:
