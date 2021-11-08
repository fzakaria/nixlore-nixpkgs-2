From: "yrd" <yrd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/prometheus: add option to support 'alert_relabel_configs'
Date: Mon, 08 Nov 2021 20:40:02 +0000
Message-ID: <136672.rc745076031@nixpkgs.nixlore.dev>
In-Reply-To: <136672.patch.fe83bf45e7f9@nixpkgs.nixlore.dev>
References: <136672@nixpkgs.nixlore.dev> <136672.patch.fe83bf45e7f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136672#discussion_r745076031
X-GitHub-Login: yrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/default.nix b/nixos/modules/services/monitoring/prometheus/default.nix
> @@ -851,6 +852,22 @@ in {
>        '';
>      };
>  
> +    alertRelabelConfigs = mkOption {
> +      type = types.listOf types.attrs;

There is actually an existing type for relabling configs:
```suggestion
      type = types.listOf promTypes.relabel_config;
```
