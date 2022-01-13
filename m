From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ergochat: init at 2.9.1 (+ module/test)
Date: Thu, 13 Jan 2022 10:10:20 +0000
Message-ID: <154805.rc783811897@nixpkgs.nixlore.dev>
In-Reply-To: <154805.rc783567676@nixpkgs.nixlore.dev>
References: <154805@nixpkgs.nixlore.dev> <154805.rc783567676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154805#discussion_r783811897
X-GitHub-Login: lassulus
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

IMHO this is the expected user experience, this is a good compromise between the minimal config and the default config shipped by ergo. if you don't want some features you can just disable them. for example via `settings.history.enabled = false` and all history related features don't have any effect anymore. if you want to have the hole history section gone you can say `settings.history = lib.mkForce {};`
