From: "malte-v" <malte-v@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/sourcehut: init
Date: Fri, 04 Jun 2021 14:04:50 +0000
Message-ID: <113244.rc645597555@nixpkgs.nixlore.dev>
In-Reply-To: <113244.patch.6d76ab1e4e9f@nixpkgs.nixlore.dev>
References: <113244@nixpkgs.nixlore.dev> <113244.patch.6d76ab1e4e9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113244#discussion_r645597555
X-GitHub-Login: malte-v
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/sourcehut/git.nix b/nixos/modules/services/misc/sourcehut/git.nix
> @@ -0,0 +1,214 @@
> [...]
> +          serviceConfig.ExecStart = "${cfg.python}/bin/celery -A ${drv.pname}.webhooks worker --loglevel=info";
> +        };
> +      };
> +    };
> +
> +    services.sourcehut.settings = {
> +      # URL git.sr.ht is being served at (protocol://domain)
> +      "git.sr.ht".origin = mkDefault "http://git.sr.ht.local";

```suggestion
      "git.sr.ht".origin = mkDefault "http://git.${cfg.originBase}";
```
This was already addressed by a previous conversation... Maybe the fix was accidentally reverted somehow?
