From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services/prometheus/exporters: add scaphandre
Date: Thu, 29 Jun 2023 13:25:25 +0000
Message-ID: <239803.rc1246618306@nixpkgs.nixlore.dev>
In-Reply-To: <239803.rc1246617166@nixpkgs.nixlore.dev>
References: <239803@nixpkgs.nixlore.dev> <239803.rc1246617166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239803#discussion_r1246618306
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters.nix b/nixos/modules/services/monitoring/prometheus/exporters.nix
> @@ -301,6 +302,21 @@ in
>          Please specify either 'services.prometheus.exporters.sql.configuration' or
>            'services.prometheus.exporters.sql.configFile'
>        '';
> +    } {
> +      assertion = cfg.scaphandre.enable -> (pkgs.stdenv.hostPlatform.isx86_64 == true);
> +      message = ''
> +        Only x86_64 host platform architecture is not supported.

And are you sure the (build) host should be x86_64? Or do you mean the (build) target, i.e: the machine that will run the code?
