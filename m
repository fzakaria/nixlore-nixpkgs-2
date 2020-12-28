From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/spacecookie: convert into settings-style service module
Date: Mon, 28 Dec 2020 05:18:18 +0000
Message-ID: <107766.rc549218600@nixpkgs.nixlore.dev>
In-Reply-To: <107766.patch.01e106aa0178@nixpkgs.nixlore.dev>
References: <107766@nixpkgs.nixlore.dev> <107766.patch.01e106aa0178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107766#discussion_r549218600
X-GitHub-Login: aanderse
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

How about
```
format = pkgs.formats.json {};
configFile = formats.generate "spacecookie.json" cfg.settings;
```
and replace `extraConfig` with an option called `settings`, `type = formats.type;`.
