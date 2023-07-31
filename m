From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/{dcgm,prometheus.exporters.dcgm}: init
Date: Mon, 31 Jul 2023 14:48:43 +0000
Message-ID: <246253.rc1279420395@nixpkgs.nixlore.dev>
In-Reply-To: <246253.patch.7e79ed2fed6c@nixpkgs.nixlore.dev>
References: <246253@nixpkgs.nixlore.dev> <246253.patch.7e79ed2fed6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246253#discussion_r1279420395
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/dcgm.nix b/nixos/modules/services/monitoring/dcgm.nix
> @@ -0,0 +1,208 @@
> [...]
> +        };
> +        serviceConfig = {
> +          # TODO(@connorbaker): Upstream's systemd config template is here: https://github.com/NVIDIA/DCGM/blob/7e1012302679e4bb7496483b32dcffb56e528c92/config-files/systemd/nvidia-dcgm.service.in
> +          # TODO(@connorbaker): Are these relevant?
> +          # AmbientCapabilities = ["CAP_SYS_ADMIN"];
> +          # CapabilityBoundingSet = ["CAP_SYS_ADMIN"];
> +
> +          WorkingDirectory = cfg.homeDir;

Maybe you also should set `StateDirectory`?
