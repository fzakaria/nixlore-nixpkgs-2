From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/grafana: refactor for RFC42
Date: Thu, 03 Nov 2022 23:14:13 +0000
Message-ID: <191768.rc1013478050@nixpkgs.nixlore.dev>
In-Reply-To: <191768.patch.9f963f36e521@nixpkgs.nixlore.dev>
References: <191768@nixpkgs.nixlore.dev> <191768.patch.9f963f36e521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191768#discussion_r1013478050
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/grafana-image-renderer.nix b/nixos/modules/services/monitoring/grafana-image-renderer.nix
> @@ -106,9 +106,9 @@ in {
>        }
>      ];
>  
> -    services.grafana.extraOptions = mkIf cfg.provisionGrafana {

Thanks for this PR @KFearsoff. As I've been a bit puzzled by it during the migration, I'd like to suggest to add a `mkRemovedOptionModule` on `services.grafana.extraOptions` with a message showing an example of how to use the new `services.grafana.settings`, especially because this settings is using a hierarchical structure instead of a flat one.
