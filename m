From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/stargazer: init
Date: Wed, 19 Apr 2023 12:56:45 +0000
Message-ID: <226584.rc1171299279@nixpkgs.nixlore.dev>
In-Reply-To: <226584.patch.35bd82f0fa7b@nixpkgs.nixlore.dev>
References: <226584@nixpkgs.nixlore.dev> <226584.patch.35bd82f0fa7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226584#discussion_r1171299279
X-GitHub-Login: felschr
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

Wouldn't it be better to expose the entire `config.ini` via `services.stargazer.settings` using `pkgs.formats.ini` & `freeformType`? You can still set default values.
Check out [RFC 42](https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md)

Here's a module where I did that: https://github.com/NixOS/nixpkgs/blob/cd749f58ba83f7155b7062dd49d08e5e47e44d50/nixos/modules/services/misc/etebase-server.nix
