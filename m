From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nginxlog_exporter: 1.3.0 -> 1.8.1 + module w/ tests
Date: Mon, 21 Dec 2020 18:38:20 +0000
Message-ID: <107292.rc546866246@nixpkgs.nixlore.dev>
In-Reply-To: <107292.patch.65fd0312778c@nixpkgs.nixlore.dev>
References: <107292@nixpkgs.nixlore.dev> <107292.patch.65fd0312778c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107292#discussion_r546866246
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/prometheus/nginxlog-exporter.nix b/pkgs/servers/monitoring/prometheus/nginxlog-exporter.nix
> @@ -1,21 +1,21 @@
> [...]
> -  goPackagePath = "github.com/martin-helmich/prometheus-nginxlog-exporter";
> +  vendorSha256 = "130hq19y890amxhjywg5blassl8br2p9d62aai8fj839p3p2a7zp";
>  
> -  goDeps = ./nginxlog-exporter_deps.nix;
> +  subPackages = [ "." ];
>  
> -  doCheck = true;
> +  runVend = true;

Could you reference your test in the package for ofborg to pick it up? :)
```suggestion
  runVend = true;
  
  passthru.tests = { inherit (nixosTests.prometheus-exporters) nginxlog; };
```
