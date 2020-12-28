From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add lotide, hitide and service definitions for both
Date: Mon, 28 Dec 2020 20:42:41 +0000
Message-ID: <107505.rc549480956@nixpkgs.nixlore.dev>
In-Reply-To: <107505.rc548543065@nixpkgs.nixlore.dev>
References: <107505@nixpkgs.nixlore.dev> <107505.rc548543065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107505#discussion_r549480956
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/lotide.nix b/nixos/modules/services/web-apps/lotide.nix
> @@ -0,0 +1,104 @@
> [...]
> +      '';
> +
> +      example = "/var/lotide/imgs";
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {
> +    systemd.services.lotide = {

Hm. After some more thinking about the whole thing, I guess it is not a good idea to include a .service file from upstream - because lotide/hitide is configured via environment variables... A user actually _wants_ to overwrite the environment of the services. Having a .service file prevents that (from my understanding).
