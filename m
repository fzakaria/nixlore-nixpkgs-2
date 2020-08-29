From: "zopieux" <zopieux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add rtl_433 Prometheus exporter
Date: Sat, 29 Aug 2020 00:26:55 +0000
Message-ID: <96511.rc479583259@nixpkgs.nixlore.dev>
In-Reply-To: <96511.patch.121bc17ab970@nixpkgs.nixlore.dev>
References: <96511@nixpkgs.nixlore.dev> <96511.patch.121bc17ab970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96511#discussion_r479583259
X-GitHub-Login: zopieux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters.nix b/nixos/modules/services/monitoring/prometheus/exporters.nix
> @@ -224,6 +225,8 @@ in
>      services.prometheus.exporters.minio.minioAccessSecret = mkDefault config.services.minio.secretKey;
>    })] ++ [(mkIf config.services.rspamd.enable {
>      services.prometheus.exporters.rspamd.url = mkDefault "http://localhost:11334/stat";
> +  })] ++ [(mkIf config.services.prometheus.exporters.rtl_433.enable {
> +    hardware.rtl-sdr.enable = mkDefault true;

@willibutz Hi, I'm introducing a prom exporter that has a dependency on {a udev ruleset, the `plugdev` group}, which I've abstracted away through this `config.hardware.rtl-sdr` module (available in this PR).

I'm trying to figure out the proper way to enable the `hardware.rtl-sdr` module when the `rtl_433` exporter is enabled too. The surrounding lines are doing the opposite (changing some exporter options when an external module is enabled) so I'm a bit confused what to do – I'm by no mean a NixOS expert. Thanks for your help!
