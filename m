From: "gaelreyrol" <gaelreyrol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services/prometheus/exporters: add scaphandre
Date: Tue, 27 Jun 2023 15:47:42 +0000
Message-ID: <239803.rc1243976064@nixpkgs.nixlore.dev>
In-Reply-To: <239803.patch.e11f06a9517b@nixpkgs.nixlore.dev>
References: <239803@nixpkgs.nixlore.dev> <239803.patch.e11f06a9517b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239803#discussion_r1243976064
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

I think I should also assert that machine runs on Intel or AMD according to the [compatibility](https://hubblo-org.github.io/scaphandre-documentation/compatibility.html) page but I don't know how to do that.
