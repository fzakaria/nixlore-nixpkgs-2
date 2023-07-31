From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/{dcgm,prometheus.exporters.dcgm}: init
Date: Mon, 31 Jul 2023 14:57:49 +0000
Message-ID: <246253.rc1279433659@nixpkgs.nixlore.dev>
In-Reply-To: <246253.patch.7e79ed2fed6c@nixpkgs.nixlore.dev>
References: <246253@nixpkgs.nixlore.dev> <246253.patch.7e79ed2fed6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246253#discussion_r1279433659
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/dcgm.nix b/nixos/modules/services/monitoring/prometheus/exporters/dcgm.nix
> @@ -0,0 +1,175 @@
> [...]
> +      default = false;
> +      description = lib.mdDoc ''
> +        Accept GPUs that are fake, for testing purposes only.
> +      '';
> +    };
> +  };
> +  serviceOpts.serviceConfig = {
> +    AmbientCapabilities = ["CAP_SYS_ADMIN"];

To me it seems like this service is only listening on a metrics endpoint of the `dcgm` service. Does it really need `CAP_SYS_ADMIN`? I could see the other one needing it though.
