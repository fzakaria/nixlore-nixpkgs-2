From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/step-ca: Declarative step-ca service
Date: Mon, 15 Feb 2021 16:26:48 +0000
Message-ID: <112322.rc576306636@nixpkgs.nixlore.dev>
In-Reply-To: <112322.patch.01b1ddfa7019@nixpkgs.nixlore.dev>
References: <112322@nixpkgs.nixlore.dev> <112322.patch.01b1ddfa7019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112322#discussion_r576306636
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/step-ca.nix b/nixos/modules/services/security/step-ca.nix
> @@ -0,0 +1,68 @@
> [...]
> +          assertion = !lib.isStorePath cfg.intermediatePasswordFile;
> +          message = "`services.step-ca.intermediatePasswordFile` points to a file in the nix store. You should use a quoted absolute path to prevent this.";
> +        }];
> +
> +      systemd.packages = [ pkgs.step-ca ];
> +
> +      # configuration file indirection is needed to support reloading
> +      environment.etc."smallstep-ca.json".source = configFile;

I think you want `systemd.services.step-ca.restartTriggers = [ cfg.settings ];`

https://search.nixos.org/options?channel=20.09&show=systemd.services.%3Cname%3E.restartTriggers&from=0&size=50&sort=relevance&query=restartTriggers
