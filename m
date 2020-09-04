From: "elseym" <elseym@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] unifi-poller: add service and prometheus-exporter
Date: Fri, 04 Sep 2020 10:51:51 +0000
Message-ID: <96830.rc483542048@nixpkgs.nixlore.dev>
In-Reply-To: <96830.rc483024649@nixpkgs.nixlore.dev>
References: <96830@nixpkgs.nixlore.dev> <96830.rc483024649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96830#discussion_r483542048
X-GitHub-Login: elseym
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/unifi-poller.nix b/nixos/modules/services/monitoring/unifi-poller.nix
> @@ -0,0 +1,227 @@
> [...]
> +          description = ''
> +            Hash, with md5, client names and MAC addresses. This attempts
> +            to protect personally identifiable information.
> +          '';
> +        };
> +        verify_ssl = mkOption {
> +          type = types.bool;
> +          default = false;

see comment from line 107.

i will change both `verify_ssl` defaults to true because users should be aware. but i still think this is a trade-off in user experience, though i don't know whats ultimately "right" in such cases...
