From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/sourcehut: init
Date: Tue, 30 Mar 2021 16:56:23 +0000
Message-ID: <113244.rc604272931@nixpkgs.nixlore.dev>
In-Reply-To: <113244.patch.6d76ab1e4e9f@nixpkgs.nixlore.dev>
References: <113244@nixpkgs.nixlore.dev> <113244.patch.6d76ab1e4e9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113244#discussion_r604272931
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/sourcehut/git.nix b/nixos/modules/services/misc/sourcehut/git.nix
> @@ -0,0 +1,222 @@
> [...]
> +          description = "git.sr.ht website service";
> +
> +          serviceConfig.ExecStart = "${cfg.python}/bin/gunicorn ${drv.pname}.app:app -b ${cfg.address}:${toString port}";
> +        };
> +
> +        gitsrht-webhooks = {
> +          after = [ "postgresql.service" "network.target" ];
> +          requires = [ "postgresql.service" ];

```suggestion
          bindsTo = [ "postgresql.service" ];
```
and a couple more times
