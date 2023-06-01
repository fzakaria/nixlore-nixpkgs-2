From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] slskd: init module
Date: Thu, 01 Jun 2023 11:51:01 +0000
Message-ID: <233648.rc1213033887@nixpkgs.nixlore.dev>
In-Reply-To: <233648.rc1205923287@nixpkgs.nixlore.dev>
References: <233648@nixpkgs.nixlore.dev> <233648.rc1205923287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233648#discussion_r1213033887
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/slskd.nix b/nixos/modules/services/web-apps/slskd.nix
> @@ -0,0 +1,207 @@
> [...]
> +        RestrictSUIDSGID = true;
> +      };
> +    };
> +
> +    networking.firewall.allowedTCPPorts = lib.optional cfg.openFirewall cfg.settings.soulseek.listen_port;
> +
> +    # Enable rotation of log files
> +    systemd.services.slskd-logrotate = lib.mkIf cfg.enableLogrotate {

I don't understand what this has to do with a nginx/apache. Right now the option is misleading. Either we use logrotate or we rename the option to better reflect that it isn't using logrotate.
