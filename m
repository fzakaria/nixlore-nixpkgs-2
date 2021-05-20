From: "malte-v" <malte-v@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/sourcehut: init
Date: Thu, 20 May 2021 19:36:07 +0000
Message-ID: <113244.rc636412559@nixpkgs.nixlore.dev>
In-Reply-To: <113244.patch.eb70b11e9751@nixpkgs.nixlore.dev>
References: <113244@nixpkgs.nixlore.dev> <113244.patch.eb70b11e9751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113244#discussion_r636412559
X-GitHub-Login: malte-v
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

Shouldn't that be just `cfg.originBase`? `https://hub.sr.ht` redirects to `https://sr.ht`.
