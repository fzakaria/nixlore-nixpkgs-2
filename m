From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/services.prometheus.exporters.ipmi: new module along with underlying ipmi_exporter package
Date: Wed, 31 Aug 2022 19:17:30 +0000
Message-ID: <188754.rc959942305@nixpkgs.nixlore.dev>
In-Reply-To: <188754.rc958874254@nixpkgs.nixlore.dev>
References: <188754@nixpkgs.nixlore.dev> <188754.rc958874254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188754#discussion_r959942305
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

Something along the lines of:
```nix
assertions = [
  {
    assertion = lib.hasPrefix "/tmp/" cfg.configFile;
    message = "Configuration file blah blah blah!";
  }
];
```
