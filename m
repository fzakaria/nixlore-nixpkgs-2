From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/spacecookie: convert into settings-style service module
Date: Mon, 28 Dec 2020 10:56:33 +0000
Message-ID: <107766.rc549304855@nixpkgs.nixlore.dev>
In-Reply-To: <107766.rc549218600@nixpkgs.nixlore.dev>
References: <107766@nixpkgs.nixlore.dev> <107766.rc549218600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107766#discussion_r549304855
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/spacecookie.nix b/nixos/modules/services/networking/spacecookie.nix
> @@ -4,9 +4,14 @@ with lib;
> [...]
> -  configFile = pkgs.writeText "spacecookie.json" (lib.generators.toJSON {} {
> +
> +  spacecookieConfig = {
>      inherit (cfg) hostname port root;
> -  });
> +  } // cfg.extraConfig;
> +
> +  configFile = pkgs.writeText "spacecookie.json"

The approach described in <https://github.com/NixOS/rfcs/pull/42> is actually a good fit for this module and the changes in the next release of `spacecookie`.

Is it possible to add optional options without defaults, so we'd still have documentation for options under `settings`?
