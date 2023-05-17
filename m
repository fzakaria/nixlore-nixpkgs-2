From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pretalx: init at 2.3.2
Date: Wed, 17 May 2023 14:45:54 +0000
Message-ID: <231684.rc1196638099@nixpkgs.nixlore.dev>
In-Reply-To: <231684.rc1196561300@nixpkgs.nixlore.dev>
References: <231684@nixpkgs.nixlore.dev> <231684.rc1196561300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231684#discussion_r1196638099
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/pretalx.nix b/nixos/modules/services/web-apps/pretalx.nix
> @@ -0,0 +1,405 @@
> [...]
> +          fi
> +
> +          echo "Run 'pretalx-manage init' to initialize your instance! Then log in at ${cfg.settings.site.url}/orga/."
> +        '';
> +        serviceConfig = {
> +          ExecStart = "${cfg.package.python.pkgs.gunicorn}/bin/gunicorn --bind unix:/run/pretalx/pretalx.sock ${cfg.gunicorn.extraArgs} pretalx.wsgi";
> +        } // commonServiceConfig;
> +      } // commonUnitConfig;

Went for `recursiveUpdate`.
