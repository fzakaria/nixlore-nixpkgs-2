From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prometheus-shelly-exporter: init at 1.0.0
Date: Wed, 01 Feb 2023 18:41:22 +0000
Message-ID: <213534.rc1093599527@nixpkgs.nixlore.dev>
In-Reply-To: <213534.patch.9f17e032e7e7@nixpkgs.nixlore.dev>
References: <213534@nixpkgs.nixlore.dev> <213534.patch.9f17e032e7e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213534#discussion_r1093599527
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/shelly.nix b/nixos/modules/services/monitoring/prometheus/exporters/shelly.nix
> @@ -0,0 +1,27 @@
> [...]
> +    };
> +  };
> +  serviceOpts = {
> +    serviceConfig = {
> +      ExecStart = ''
> +        ${pkgs.bash}/bin/bash -c "${pkgs.prometheus-shelly-exporter}/bin/shelly_exporter \
> +          -metrics-file ${cfg.metrics-file} \
> +          -listen-address ${cfg.listenAddress}:${toString cfg.port}"

```suggestion
        ${pkgs.prometheus-shelly-exporter}/bin/shelly_exporter \
          -metrics-file ${cfg.metrics-file} \
          -listen-address ${cfg.listenAddress}:${toString cfg.port}
```

It does not look like the `bash -c` is needed. The service can be started without it.
