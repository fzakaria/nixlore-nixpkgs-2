From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] unifi-poller: add service and prometheus-exporter
Date: Thu, 03 Sep 2020 20:07:00 +0000
Message-ID: <96830.rc483224781@nixpkgs.nixlore.dev>
In-Reply-To: <96830.rc483018906@nixpkgs.nixlore.dev>
References: <96830@nixpkgs.nixlore.dev> <96830.rc483018906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96830#discussion_r483224781
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/unifi-poller.nix b/nixos/modules/services/monitoring/unifi-poller.nix
> @@ -0,0 +1,227 @@
> [...]
> +          type = types.str;
> +          default = "https://unifi:8443";
> +          description = ''
> +            URL of the Unifi controller.
> +          '';
> +        };
> +        sites = mkOption {
> +          type = with types; listOf (oneOf [ (enum [ "default" "all" ]) str ]);

Right, but wouldn't it make more sense to have them outside the list as in the type I suggested? So you can set `sites = "all";` which is more clearly a special value than `sites = ["all"];`
