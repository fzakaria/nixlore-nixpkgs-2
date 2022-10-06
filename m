From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] karma: init at 0.108
Date: Thu, 06 Oct 2022 00:48:17 +0000
Message-ID: <191922.rc988460874@nixpkgs.nixlore.dev>
In-Reply-To: <191922.patch.8d5a404437ab@nixpkgs.nixlore.dev>
References: <191922@nixpkgs.nixlore.dev> <191922.patch.8d5a404437ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191922#discussion_r988460874
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/karma.nix b/nixos/modules/services/monitoring/karma.nix
> @@ -0,0 +1,179 @@
> [...]
> +        };
> +        prefix = cfg.urlPrefix;
> +      };
> +    };
> +
> +    processedConfigFile = pkgs.writeText "karma.yaml" (generators.toYAML { } configText);
> +
> +    configFile = "${if cfg.configFile != null then cfg.configFile else processedConfigFile}";

See `default` value of `configFile` option on why you can drop this.
