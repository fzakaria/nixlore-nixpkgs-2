From: "ppom0" <ppom0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] slskd: init module
Date: Thu, 01 Jun 2023 14:52:31 +0000
Message-ID: <233648.rc1213282920@nixpkgs.nixlore.dev>
In-Reply-To: <233648.rc1205923287@nixpkgs.nixlore.dev>
References: <233648@nixpkgs.nixlore.dev> <233648.rc1205923287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233648#discussion_r1213282920
X-GitHub-Login: ppom0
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

Forget about nginx or apache, it wasn't clear indeed. I'm renaming the option.
