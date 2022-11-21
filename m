From: "NukaDuka" <NukaDuka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/prometheus-pve-exporter: Use LoadCredentials to make configFiles readable to DynamicUser
Date: Mon, 21 Nov 2022 17:56:46 +0000
Message-ID: <202087.rc1028367411@nixpkgs.nixlore.dev>
In-Reply-To: <202087.patch.5ed08d83f71a@nixpkgs.nixlore.dev>
References: <202087@nixpkgs.nixlore.dev> <202087.patch.5ed08d83f71a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202087#discussion_r1028367411
X-GitHub-Login: NukaDuka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/pve.nix b/nixos/modules/services/monitoring/prometheus/exporters/pve.nix
> @@ -112,7 +113,9 @@ in
>            ${toString cfg.port} ${cfg.listenAddress}
>        '';
>      } // optionalAttrs (cfg.environmentFile != null) {
> -          EnvironmentFile = cfg.environmentFile;
> +          EnvironmentFile ="${cfg.environmentFile}";
> +    } // optionalAttrs (cfg.configFile != null) {
> +          LoadCredential="configFile:${cfg.configFile}";
>      };

We handled the case when `cfg.configFile` is null, in line 13,  so we can probably directly add the LoadCredential option to this unit.


```suggestion
    };
```
