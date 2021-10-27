From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/prometheus: optionally support reloading on config changes
Date: Wed, 27 Oct 2021 20:34:26 +0000
Message-ID: <143147.rc737824963@nixpkgs.nixlore.dev>
In-Reply-To: <143147.patch.f12e976aded8@nixpkgs.nixlore.dev>
References: <143147@nixpkgs.nixlore.dev> <143147.patch.f12e976aded8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143147#discussion_r737824963
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/default.nix b/nixos/modules/services/monitoring/prometheus/default.nix
> @@ -7,6 +7,16 @@ let
>  
>    workingDir = "/var/lib/" + cfg.stateDir;
>  
> +  prometheusYmlOut = "${workingDir}/prometheus-substituted.yaml";
> +
> +  reload = pkgs.writeShellScriptBin "reload-prometheus" ''
> +    PATH="${makeBinPath [ pkgs.gnugrep pkgs.systemd pkgs.coreutils ]}"

```suggestion
    PATH="${makeBinPath with pkgs; [ gnugrep systemd coreutils ]}"
```
