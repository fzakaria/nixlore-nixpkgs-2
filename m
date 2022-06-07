From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafana-mimir: fix package name in module
Date: Tue, 07 Jun 2022 12:50:12 +0000
Message-ID: <176635.rc891180616@nixpkgs.nixlore.dev>
In-Reply-To: <176635.rc890865129@nixpkgs.nixlore.dev>
References: <176635@nixpkgs.nixlore.dev> <176635.rc890865129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176635#discussion_r891180616
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/mimir.nix b/nixos/modules/services/monitoring/mimir.nix
> @@ -29,7 +29,7 @@ in {
>  
>    config = mkIf cfg.enable {
>      # for mimirtool
> -    environment.systemPackages = [ pkgs.mimir ];
> +    environment.systemPackages = [ pkgs.grafana-mimir ];

grafana-loki was introduced because there is already a loki package.
The only mimir reference is this one, I feel it makes things a little easier to reference.
that being said, if you feel strongly about this, happy to merge an MR that way.
