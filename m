From: "zopieux" <zopieux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add rtl_433 Prometheus exporter
Date: Fri, 23 Oct 2020 18:31:14 +0000
Message-ID: <96511.rc511066531@nixpkgs.nixlore.dev>
In-Reply-To: <96511.rc479583259@nixpkgs.nixlore.dev>
References: <96511@nixpkgs.nixlore.dev> <96511.rc479583259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96511#discussion_r511066531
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

ACK, not touching this.
