From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] anuko-time-tracker: init at 1.22.19.5806
Date: Wed, 05 Apr 2023 20:12:04 +0000
Message-ID: <214063.rc1158964720@nixpkgs.nixlore.dev>
In-Reply-To: <214063.patch.7532dbaa32f6@nixpkgs.nixlore.dev>
References: <214063@nixpkgs.nixlore.dev> <214063.patch.7532dbaa32f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214063#discussion_r1158964720
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/anuko-time-tracker.nix b/nixos/modules/services/web-apps/anuko-time-tracker.nix
> @@ -0,0 +1,356 @@
> [...]
> +            RemainAfterExit = true;
> +          };
> +          wantedBy = [ "phpfpm-anuko-time-tracker.service" ];
> +          after = [ "mysql.service" ];
> +          script = ''
> +            mkdir -p ${cfg.dataDir}/templates_c
> +            chown -R ${cfg.user} ${cfg.dataDir}
> +          '';

We are using tmpfiles.d to do this
