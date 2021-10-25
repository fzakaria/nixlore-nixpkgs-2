From: "pstn" <pstn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Conduit
Date: Mon, 25 Oct 2021 17:03:16 +0000
Message-ID: <124435.rc735795527@nixpkgs.nixlore.dev>
In-Reply-To: <124435.rc701223074@nixpkgs.nixlore.dev>
References: <124435@nixpkgs.nixlore.dev> <124435.rc701223074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124435#discussion_r735795527
X-GitHub-Login: pstn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/matrix-conduit.nix b/nixos/modules/services/misc/matrix-conduit.nix
> @@ -0,0 +1,194 @@
> [...]
> +          Restart = "on-failure";
> +          RestartSec = 10;
> +          StartLimitBurst = 5;
> +        };
> +      };
> +      services.nginx = mkIf cfg.nginx.enable {
> +        enable = mkDefault true;
> +        virtualHosts.${cfg.settings.global.server_name} = {

Removing the support would also mean rewriting the tests and implementing the exact same functionality only there since conduit will **not** function without a tls terminator.

Furthermore the place to discuss arguments pro ant contra of including elements in the module is here. If people want to chime in, they are more than welcome to do so but just mentioning the result of a conversation without any arguments is not basis for a technical discussion.
