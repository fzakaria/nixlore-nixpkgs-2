From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] prometheus-dmarc-exporter: don't use poetry2nix
Date: Tue, 31 May 2022 22:34:08 +0000
Message-ID: <174804.rc886179859@nixpkgs.nixlore.dev>
In-Reply-To: <174804.patch.aff15c41fc90@nixpkgs.nixlore.dev>
References: <174804@nixpkgs.nixlore.dev> <174804.patch.aff15c41fc90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174804#discussion_r886179859
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/prometheus/dmarc-exporter/default.nix b/pkgs/servers/monitoring/prometheus/dmarc-exporter/default.nix
> @@ -1,62 +1,14 @@
> [...]
> -  env = python.withPackages (p: [ p.dmarc-metrics-exporter ]);
> +  env = python3.withPackages (p: [ p.dmarc-metrics-exporter ]);
>  in
>  
> -(pkgs.writeShellScriptBin "prometheus-dmarc-exporter" ''
> +(writeShellScriptBin "prometheus-dmarc-exporter" ''
>    export PYTHONPATH="${env}/lib/${env.libPrefix}/site-packages''${PYTHONPATH:+:}''${PYTHONPATH}"
>    exec ${env}/bin/python3 -m dmarc_metrics_exporter "$@"

Wouldn't that be covered by what `buildPythonApplication` offers?
