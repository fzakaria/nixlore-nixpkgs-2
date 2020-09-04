From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] unifi-poller: add service and prometheus-exporter
Date: Fri, 04 Sep 2020 18:37:53 +0000
Message-ID: <96830.rc483789721@nixpkgs.nixlore.dev>
In-Reply-To: <96830.rc481063996@nixpkgs.nixlore.dev>
References: <96830@nixpkgs.nixlore.dev> <96830.rc481063996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96830#discussion_r483789721
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/unifi-poller.nix b/nixos/modules/services/monitoring/unifi-poller.nix
> @@ -0,0 +1,227 @@
> [...]
> +        default = "unifi";
> +        description = ''
> +          Database name. Database should exist.
> +        '';
> +      };
> +      verify_ssl = mkOption {
> +        type = types.bool;
> +        default = false;

I think this is an issue to raise upstream. ~~That said, if upstream were to change the default, our default will still be not to verify certificates, which I'm still a little uncomfortable with.~~ our default is the safer version now
