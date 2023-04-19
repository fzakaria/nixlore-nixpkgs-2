From: "gaykitty" <gaykitty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/stargazer: init
Date: Wed, 19 Apr 2023 14:46:47 +0000
Message-ID: <226584.rc1171457156@nixpkgs.nixlore.dev>
In-Reply-To: <226584.rc1171299279@nixpkgs.nixlore.dev>
References: <226584@nixpkgs.nixlore.dev> <226584.rc1171299279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226584#discussion_r1171457156
X-GitHub-Login: gaykitty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/stargazer.nix b/nixos/modules/services/web-servers/stargazer.nix
> @@ -0,0 +1,198 @@
> [...]
> +    regen-certs = ${boolToString cfg.regenCerts}
> +    ${optionalString (cfg.certLifetime != "") "cert-lifetime = ${cfg.certLifetime}"}
> +
> +  '';
> +  routesFile = routesFormat.generate "router.ini" cfg.routes;
> +  configFile = pkgs.runCommand "config.ini" { } ''
> +    cat ${globalFile} ${routesFile} > $out
> +  '';

I believe that's not currently possible for this package due to #107491 and stargazer requiring global ini values. etebase-server uses a section called "global", stargazer requires some setting to be sectionless, which `pkgs.formats.ini` does not currently support.
