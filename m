From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prometheus-pve-exporter: init at 2.2.2
Date: Wed, 02 Mar 2022 14:06:45 +0000
Message-ID: <159986.rc817722872@nixpkgs.nixlore.dev>
In-Reply-To: <159986.patch.3fa7cc7ac697@nixpkgs.nixlore.dev>
References: <159986@nixpkgs.nixlore.dev> <159986.patch.3fa7cc7ac697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159986#discussion_r817722872
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -21721,6 +21721,8 @@ with pkgs;
>    prometheus-postgres-exporter = callPackage ../servers/monitoring/prometheus/postgres-exporter.nix { };
>    prometheus-process-exporter = callPackage ../servers/monitoring/prometheus/process-exporter.nix { };
>    prometheus-pushgateway = callPackage ../servers/monitoring/prometheus/pushgateway.nix { };
> +  inherit (callPackage ../servers/monitoring/prometheus/pve-exporter.nix { })
> +    prometheus-pve-exporter;

I don't think we need that extra file

```suggestion
  prometheus-pve-exporter = python3Packages.toPythonApplication python3Packages.prometheus-pve-exporter;
```
