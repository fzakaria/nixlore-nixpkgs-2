From: "stackshadow" <stackshadow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] code-server: init code-server-module
Date: Mon, 30 Aug 2021 16:50:10 +0000
Message-ID: <135601.rc698646868@nixpkgs.nixlore.dev>
In-Reply-To: <135601.rc698037483@nixpkgs.nixlore.dev>
References: <135601@nixpkgs.nixlore.dev> <135601.rc698037483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135601#discussion_r698646868
X-GitHub-Login: stackshadow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/code-server.nix b/nixos/modules/services/web-apps/code-server.nix
> @@ -0,0 +1,109 @@
> [...]
> +      };
> +      serviceConfig = {
> +        ExecStart = "${cfg.package}/bin/code-server --disable-telemetry --bind-addr ${cfg.host}:${cfg.port} --auth ${cfg.auth}";
> +        ExecReload = "${pkgs.coreutils}/bin/kill -HUP $MAINPID";
> +        RuntimeDirectory = "${cfg.package}";
> +        User = "${cfg.user}";
> +        Restart = "on-failure";
> +        # for ping probes

This is a web service and i run it currently on a server. If it crash, it should auto-restart the service on failure.
