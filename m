From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-nginx-exporter: not a boolean option
Date: Mon, 22 Nov 2021 14:13:02 +0000
Message-ID: <146647.rc754315806@nixpkgs.nixlore.dev>
In-Reply-To: <146647.patch.4d4a12c0fd1e@nixpkgs.nixlore.dev>
References: <146647@nixpkgs.nixlore.dev> <146647.patch.4d4a12c0fd1e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146647#discussion_r754315806
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/nginx.nix b/nixos/modules/services/monitoring/prometheus/exporters/nginx.nix
> @@ -47,10 +47,10 @@ in
>        ExecStart = ''
>          ${pkgs.prometheus-nginx-exporter}/bin/nginx-prometheus-exporter \
>            --nginx.scrape-uri '${cfg.scrapeUri}' \
> -          --nginx.ssl-verify ${boolToString cfg.sslVerify} \
> +          ${if cfg.sslVerify then "--nginx.ssl-verify" else ""} \

```suggestion
          ${lib.optionalString cfg.sslVerify "--nginx.ssl-verify"} \
```
