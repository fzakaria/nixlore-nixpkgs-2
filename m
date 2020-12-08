From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/uwsgi: run with capabilities instead of root
Date: Tue, 08 Dec 2020 09:36:50 +0000
Message-ID: <106082.rc538181057@nixpkgs.nixlore.dev>
In-Reply-To: <106082.rc537965085@nixpkgs.nixlore.dev>
References: <106082@nixpkgs.nixlore.dev> <106082.rc537965085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106082#discussion_r538181057
X-GitHub-Login: rnhmjoj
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

I think RuntimeDirectory can only manage directories under `/run/<name>`, can I use it to set up a directory at a user-supplied location?
