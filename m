From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] prometheus-influxdb-exporter: init at 0.8.0
Date: Thu, 29 Jul 2021 12:18:37 +0000
Message-ID: <131578.rc679097409@nixpkgs.nixlore.dev>
In-Reply-To: <131578.patch.41724be4e6ef@nixpkgs.nixlore.dev>
References: <131578@nixpkgs.nixlore.dev> <131578.patch.41724be4e6ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131578#discussion_r679097409
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/prometheus/influxdb-exporter.nix b/pkgs/servers/monitoring/prometheus/influxdb-exporter.nix
> @@ -0,0 +1,38 @@
> [...]
> +    repo = "influxdb_exporter";
> +    sha256 = "sha256-aNj4ru3yDet+jdcEpckFVaymmjWmKzTMPcTxPMNFbgo=";
> +  };
> +
> +  vendorSha256 = null;
> +
> +  buildFlagsArray = let
> +    goPackagePath = "github.com/prometheus/influxdb_exporter";

This variable is nowhere used. Also ldflags should be used instead of buildFlagsArray.
