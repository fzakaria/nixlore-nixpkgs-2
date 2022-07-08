From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/alps: init module
Date: Fri, 08 Jul 2022 14:26:38 +0000
Message-ID: <180598.rc916871498@nixpkgs.nixlore.dev>
In-Reply-To: <180598.rc916746903@nixpkgs.nixlore.dev>
References: <180598@nixpkgs.nixlore.dev> <180598.rc916746903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180598#discussion_r916871498
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/alps.nix b/nixos/modules/services/web-apps/alps.nix
> @@ -0,0 +1,99 @@
> [...]
> +          -theme ${cfg.theme}\
> +          imaps://${cfg.imaps.host}:${toString cfg.imaps.port}\
> +          smpts://${cfg.smtps.host}:${toString cfg.smtps.port}
> +      '';
> +
> +      serviceConfig = {
> +        StateDirectory = "alps";
> +        WorkingDirectory = pkgs.alps.public;

This should be set back to /var/lib/alps to ensure that anything written into cwd by alps is persisted in the state-directory.
