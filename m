From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/{dcgm,prometheus.exporters.dcgm}: init
Date: Mon, 31 Jul 2023 14:23:51 +0000
Message-ID: <246253.rc1279376964@nixpkgs.nixlore.dev>
In-Reply-To: <246253.rc1278655091@nixpkgs.nixlore.dev>
References: <246253@nixpkgs.nixlore.dev> <246253.rc1278655091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246253#discussion_r1279376964
X-GitHub-Login: h7x4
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

I feel like supporting `ALL` in the first place is a little weird, but we could map it to `0.0.0.0`. I believe it should be functionally the same
