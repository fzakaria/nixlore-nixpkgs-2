From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/grafana-agent: add `extraFlags` option
Date: Fri, 05 May 2023 11:12:37 +0000
Message-ID: <228883.rc1185970912@nixpkgs.nixlore.dev>
In-Reply-To: <228883.patch.6eff44fff53b@nixpkgs.nixlore.dev>
References: <228883@nixpkgs.nixlore.dev> <228883.patch.6eff44fff53b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228883#discussion_r1185970912
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/grafana-agent.nix b/nixos/modules/services/monitoring/grafana-agent.nix
> @@ -37,11 +32,22 @@ in
>        };
>      };
>  
> +    extraFlags = mkOption {
> +      type = with types; listOf str;
> +      default = [ "-config.expand-env" ];

We want to make sure that `-config.expand-env` stays around even if the user provides a value because it's used to inject the $STATE_DIRECTORY below. Either keep it in the default command-line, or set it with in the config section so it sticks around.
