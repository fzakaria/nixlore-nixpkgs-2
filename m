From: "madonius" <madonius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/alps: init module
Date: Fri, 22 Jul 2022 15:26:05 +0000
Message-ID: <180598.rc927762595@nixpkgs.nixlore.dev>
In-Reply-To: <180598.rc916747898@nixpkgs.nixlore.dev>
References: <180598@nixpkgs.nixlore.dev> <180598.rc916747898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180598#discussion_r927762595
X-GitHub-Login: madonius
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

The matter with that is that the software is searching for the themes and the plugins in its working directory. (Yes I know, this should™ be configurable)
Copying the respective directories to `/var/lib/` did not work out because after restarting the service, systemd's ephemeral user changed and the service did ofcourse not start due to missing permissions on the directories.
A solution to that would be appreciated
