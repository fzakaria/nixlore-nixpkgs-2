From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/sourcehut: init
Date: Sat, 27 Feb 2021 16:51:55 +0000
Message-ID: <113244.rc584156600@nixpkgs.nixlore.dev>
In-Reply-To: <113244.rc584155489@nixpkgs.nixlore.dev>
References: <113244@nixpkgs.nixlore.dev> <113244.rc584155489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113244#discussion_r584156600
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/sourcehut/git.nix b/nixos/modules/services/misc/sourcehut/git.nix
> @@ -0,0 +1,220 @@
> [...]
> +          serviceConfig.ExecStart = "${cfg.python}/bin/celery -A ${drv.pname}.webhooks worker --loglevel=info";
> +        };
> +      };
> +    };
> +
> +    services.sourcehut.settings = {
> +      # URL git.sr.ht is being served at (protocol://domain)
> +      "git.sr.ht".origin = mkDefault "http://git.sr.ht.local";

In most cases default should then be https. But then it won’t work for pure local deployments (haven’t tested that too much). Would be nice if defaults could support both an acme setup with TLS and pure local.
