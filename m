From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prometheus-sachet: init at 0.3.1
Date: Mon, 15 Aug 2022 15:23:21 +0000
Message-ID: <129753.rc945869818@nixpkgs.nixlore.dev>
In-Reply-To: <129753.patch.3ade72d0ef66@nixpkgs.nixlore.dev>
References: <129753@nixpkgs.nixlore.dev> <129753.patch.3ade72d0ef66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129753#discussion_r945869818
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/sachet.nix b/nixos/modules/services/monitoring/prometheus/sachet.nix
> @@ -0,0 +1,86 @@
> [...]
> +      assertions = singleton {
> +        assertion = cfg.configuration != null;
> +        message = "Can not enable sachet without a configuration.";
> +      };
> +    }) (mkIf cfg.enable {
> +        systemd.services.sachet = {
> +          wantedBy = [ "multi-user.target" ];
> +          after = [ "network-online.target" ];

```suggestion
          after = [ "network.target" "network-online.target" ];
```
