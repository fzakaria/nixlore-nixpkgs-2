From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] shellhub-agent: Add service and package expressions
Date: Sat, 26 Dec 2020 16:41:15 +0000
Message-ID: <104419.rc549009553@nixpkgs.nixlore.dev>
In-Reply-To: <104419.rc548930064@nixpkgs.nixlore.dev>
References: <104419@nixpkgs.nixlore.dev> <104419.rc548930064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104419#discussion_r549009553
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/shellhub-agent.nix b/nixos/modules/services/networking/shellhub-agent.nix
> @@ -0,0 +1,80 @@
> [...]
> +
> +      serviceConfig = {
> +        Restart = "on-failure";
> +        ExecStart = "${pkgs.shellhub-agent}/bin/agent";
> +      };
> +    };
> +
> +    environment.systemPackages = [ pkgs.shellhub-agent ];

Absolutely. I reworked the commits as suggested by @jonringer, so I think it is fine now. @aanderse, please take a look as well.
