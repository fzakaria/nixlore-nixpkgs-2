From: "ppom0" <ppom0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] slskd: init module
Date: Fri, 26 May 2023 08:03:43 +0000
Message-ID: <233648.rc1206382382@nixpkgs.nixlore.dev>
In-Reply-To: <233648.rc1205923287@nixpkgs.nixlore.dev>
References: <233648@nixpkgs.nixlore.dev> <233648.rc1205923287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233648#discussion_r1206382382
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

Log rotate is made to rotate a file that would otherwise grow indefinitely.
It's still possible to use logrotate when files are already split by the program which creates them, but in a [very hacky way](https://stackoverflow.com/questions/8962477/logrotate-files-with-date-in-the-file-name). It seems to work but it's not that clean imo. Still, it permits to reuse the service if the machine already runs nginx or apache. What do you prefer?
