From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/sourcehut: init
Date: Wed, 24 Feb 2021 18:52:09 +0000
Message-ID: <113244.rc582216874@nixpkgs.nixlore.dev>
In-Reply-To: <113244.rc582206768@nixpkgs.nixlore.dev>
References: <113244@nixpkgs.nixlore.dev> <113244.rc582206768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113244#discussion_r582216874
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/sourcehut/builds.nix b/nixos/modules/services/misc/sourcehut/builds.nix
> @@ -0,0 +1,217 @@
> [...]
> +    };
> +
> +    services.nginx.virtualHosts."logs.sr.ht" =
> +      if scfg.enableWorker then {
> +        listen = with builtins; let address = split ":" cfg.settings."builds.sr.ht::worker".name;
> +        in [{ addr = elemAt address 0; port = lib.toInt (elemAt address 2); }];
> +        locations."/logs".root = "${scfg.statePath}";
> +      } else null;

thanks... applied!
