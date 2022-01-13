From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ergochat: init at 2.9.1 (+ module/test)
Date: Thu, 13 Jan 2022 08:34:47 +0000
Message-ID: <154805.rc783735570@nixpkgs.nixlore.dev>
In-Reply-To: <154805.rc783567676@nixpkgs.nixlore.dev>
References: <154805@nixpkgs.nixlore.dev> <154805.rc783567676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154805#discussion_r783735570
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ergochat.nix b/nixos/modules/services/networking/ergochat.nix
> @@ -0,0 +1,142 @@
> [...]
> +    cfg = config.services.ergochat;
> +    configFile = pkgs.writeText "ergo.conf" (builtins.toJSON cfg.settings);
> +
> +  in lib.mkIf cfg.enable ({
> +
> +    environment.etc."ergo.yaml".source = configFile;
> +    services.ergochat.settings =
> +      lib.mapAttrsRecursive (_: lib.mkDefault) options.services.ergochat.settings.default;

not sure it's a great user experience since this config is pretty large and we have no `mkUnset` in the module system. maybe split `settings` into two attributes (perhaps `baseSettings` and `settings`) and merge during config file generation, or use only the non-defaulted values if the user requests it.
