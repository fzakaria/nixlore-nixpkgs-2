From: "de11n" <de11n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/{dcgm,prometheus.exporters.dcgm}: init
Date: Mon, 31 Jul 2023 01:01:26 +0000
Message-ID: <246253.rc1278655091@nixpkgs.nixlore.dev>
In-Reply-To: <246253.patch.7e79ed2fed6c@nixpkgs.nixlore.dev>
References: <246253@nixpkgs.nixlore.dev> <246253.patch.7e79ed2fed6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246253#discussion_r1278655091
X-GitHub-Login: de11n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/dcgm.nix b/nixos/modules/services/monitoring/prometheus/exporters/dcgm.nix
> @@ -0,0 +1,175 @@
> [...]
> +      default = "none";
> +      description = lib.mdDoc ''
> +        ConfigMap namespace and name containing DCGM fields to collect.
> +      '';
> +    };
> +    remoteHostengineInfo = mkOption {
> +      type = types.str;
> +      default = "${config.services.dcgm.bindInterface}:${toString config.services.dcgm.port}";

I think this breaks when `bindInterface == "ALL"`. Is there a way we can make it have a sane value in that case?
