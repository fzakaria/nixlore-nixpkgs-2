From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/73] nixos/sourcehut: updates, fixes, hardening
Date: Wed, 29 Dec 2021 00:17:07 +0000
Message-ID: <133984.rc776110271@nixpkgs.nixlore.dev>
In-Reply-To: <133984.rc689054290@nixpkgs.nixlore.dev>
References: <133984@nixpkgs.nixlore.dev> <133984.rc689054290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133984#discussion_r776110271
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/sourcehut/default.nix b/nixos/modules/services/misc/sourcehut/default.nix
> @@ -94,105 +133,985 @@ in
> [...]
> +            "builds.sr.ht::worker".controlcmd = mkDefault "${image_dir}/images/control";
> +            "builds.sr.ht::worker".timeout = mkDefault "3m";
> +          })
> +        ];
> +
> +        services.nginx.virtualHosts."logs.${domain}" = mkIf (cfg.nginx.enable && cfg.builds.enableWorker) {
> +          listen = with builtins;
> +            let address = split ":" cfg.settings."builds.sr.ht::worker".name; in

This code has been commented a while ago and tagged with two FIXME.
