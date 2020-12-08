From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/uwsgi: run with capabilities instead of root
Date: Tue, 08 Dec 2020 01:37:07 +0000
Message-ID: <106082.rc537965085@nixpkgs.nixlore.dev>
In-Reply-To: <106082.patch.c00240e41e89@nixpkgs.nixlore.dev>
References: <106082@nixpkgs.nixlore.dev> <106082.patch.c00240e41e89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106082#discussion_r537965085
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/uwsgi.nix b/nixos/modules/services/web-servers/uwsgi.nix
> @@ -137,31 +150,65 @@ in {
> [...]
> +        '';
>        };
>      };
>    };
> 
>    config = mkIf cfg.enable {
> +    systemd.tmpfiles.rules = optional (cfg.runDir != "/run/uwsgi") ''
> +      d ${cfg.runDir} 775 ${cfg.user} ${cfg.group}

Is there a specific reason to provision this directory via `tmpfiles` instead of `RuntimeDirectory`? `RuntimeDirectory` is much more robust.
