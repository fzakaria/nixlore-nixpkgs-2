From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] karma: init at 0.108
Date: Thu, 06 Oct 2022 00:47:52 +0000
Message-ID: <191922.rc988460726@nixpkgs.nixlore.dev>
In-Reply-To: <191922.patch.8d5a404437ab@nixpkgs.nixlore.dev>
References: <191922@nixpkgs.nixlore.dev> <191922.patch.8d5a404437ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191922#discussion_r988460726
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/karma.nix b/nixos/modules/services/monitoring/karma.nix
> @@ -0,0 +1,179 @@
> [...]
> +    configFile = mkOption {
> +      type = with types; nullOr path;
> +      default = null;
> +      description = mdDoc ''
> +        Provides Karma with a raw config file instead of a nix-generated file.
> +      '';
> +      example = "/etc/karma/karma.conf";
> +    };

```suggestion
    configFile = mkOption {
      type = types.path;
      default = (pkgs.formats.yaml {}).generate "config.yaml" cfg.settings;
      defaultText = "A configuration file generated from the provided nix attributes settings option.";
      description = mdDoc ''
        Configuration file for Karma which can be used to provides Karma with a raw config file instead of the nix-generated one.
      '';
      example = "/etc/karma/karma.conf";
    };
```

Or something like that.
