From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/redshift: use config file instead of passing parameters, using RFC42
Date: Fri, 15 Jan 2021 00:36:57 +0000
Message-ID: <108739.rc557789558@nixpkgs.nixlore.dev>
In-Reply-To: <108739.patch.8e5f670aa2d7@nixpkgs.nixlore.dev>
References: <108739@nixpkgs.nixlore.dev> <108739.patch.8e5f670aa2d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108739#discussion_r557789558
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/redshift.nix b/nixos/modules/services/x11/redshift.nix
> @@ -1,29 +1,27 @@
> [...]
> +    (mkRemovedOptionModule [ "services" "redshift" "extraOptions" ] "All Redshift configuration is now available through services.redshift.settings instead.")
> +  ] ++
> +  (map (option: mkRenamedOptionModule ([ "services" "redshift" ] ++ option.old) [ "services" "redshift" "settings" "redshift" option.new ]) [
> +      { old = [ "temperature" "day" ];    new = "temp-day"; }
> +      { old = [ "temperature" "night" ];  new = "temp-night"; }
> +      { old = [ "brightness" "day" ];     new = "brightness-day"; }
> +      { old = [ "brightness" "night" ];   new = "brightness-night"; }
> +    ]);

Since we are already adding some options, maybe I could simply get those options back too with their old descriptions.

WDYT @Infinisil ?
