From: "elseym" <elseym@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] unifi-poller: add service and prometheus-exporter
Date: Thu, 03 Sep 2020 18:14:51 +0000
Message-ID: <96830.rc483167101@nixpkgs.nixlore.dev>
In-Reply-To: <96830.rc481063996@nixpkgs.nixlore.dev>
References: <96830@nixpkgs.nixlore.dev> <96830.rc481063996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96830#discussion_r483167101
X-GitHub-Login: elseym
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

yes.
though i reckon that in most instances the unifi-controller's http endpoint will use the self-signed cert from the default setup and users don't bother verifying the trust chain. i'd set the default to true but i don't know whether nixos-modules should be comfortable for users or educate them... (but there are probably many opinions on that here 🙂)
