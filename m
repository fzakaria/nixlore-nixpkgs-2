From: "gaelreyrol" <gaelreyrol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services/prometheus/exporters: add scaphandre
Date: Tue, 27 Jun 2023 17:23:06 +0000
Message-ID: <239803.rc1244101911@nixpkgs.nixlore.dev>
In-Reply-To: <239803.rc1243976064@nixpkgs.nixlore.dev>
References: <239803@nixpkgs.nixlore.dev> <239803.rc1243976064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239803#discussion_r1244101911
X-GitHub-Login: gaelreyrol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters.nix b/nixos/modules/services/monitoring/prometheus/exporters.nix
> @@ -301,6 +302,13 @@ in
> [...]
>        '';
> +    } {
> +      assertion = cfg.scaphandre.enable -> (
> +        (builtins.elem "intel_rapl_common" config.boot.kernelModules)
> +      );
> +      message = ''
> +        Please enable 'intel_rapl_common' in boot.kernelModules
> +      '';

I tried to restrict as much as possible the possibility to use Scaphandre without having the proper configuration.
