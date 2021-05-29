From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/sourcehut: init
Date: Sat, 29 May 2021 21:57:32 +0000
Message-ID: <113244.rc641988314@nixpkgs.nixlore.dev>
In-Reply-To: <113244.rc636412559@nixpkgs.nixlore.dev>
References: <113244@nixpkgs.nixlore.dev> <113244.rc636412559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113244#discussion_r641988314
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/sourcehut/hub.nix b/nixos/modules/services/misc/sourcehut/hub.nix
> @@ -0,0 +1,114 @@
> [...]
> +      "hub.sr.ht".migrate-on-upgrade = mkDefault "yes";
> +      # hub.sr.ht's OAuth client ID and secret for meta.sr.ht
> +      # Register your client at meta.example.org/oauth
> +      "hub.sr.ht".oauth-client-id = mkDefault null;
> +      "hub.sr.ht".oauth-client-secret = mkDefault null;
> +    };
> +
> +    services.nginx.virtualHosts."hub.${cfg.originBase}" = {

So we add another virtualhost for only `${cfg.originBase}` and redirect hub to that? At the moment it seems originBase defaults to the first host which happens to be `builds`
