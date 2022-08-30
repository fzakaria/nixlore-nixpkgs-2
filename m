From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/services.prometheus.exporters.ipmi: new module along with underlying ipmi_exporter package
Date: Tue, 30 Aug 2022 19:55:28 +0000
Message-ID: <188754.rc958874254@nixpkgs.nixlore.dev>
In-Reply-To: <188754.patch.866d9772120d@nixpkgs.nixlore.dev>
References: <188754@nixpkgs.nixlore.dev> <188754.patch.866d9772120d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188754#discussion_r958874254
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/ipmi.nix b/nixos/modules/services/monitoring/prometheus/exporters/ipmi.nix
> @@ -0,0 +1,54 @@
> [...]
> +        Path to configuration file that can enable TLS or authentication.
> +      '';
> +    };
> +  };
> +
> +  serviceOpts = let
> +    checkedConfigFile = checkConfigLocation cfg.configFile;
> +    checkedWebConfigFile = checkConfigLocation cfg.webConfigFile;

Wouldn't it be better to do this with `assertions = []`?
