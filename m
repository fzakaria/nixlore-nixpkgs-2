From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rimgo: init at 1.2.0 & module
Date: Tue, 12 Sep 2023 16:40:46 +0000
Message-ID: <253548.rc1323307314@nixpkgs.nixlore.dev>
In-Reply-To: <253548.rc1320524982@nixpkgs.nixlore.dev>
References: <253548@nixpkgs.nixlore.dev> <253548.rc1320524982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253548#discussion_r1323307314
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/rimgo.nix b/nixos/modules/services/web-apps/rimgo.nix
> @@ -0,0 +1,55 @@
> [...]
> +      ADDRESS = mkDefault cfg.address;
> +    };
> +    systemd.services.rimgo = {
> +      description = "Rimgo";
> +      wantedBy = ["default.target"];
> +      partOf = ["default.target"];
> +      environment = cfg.settings;
> +      serviceConfig.ExecStart = "${cfg.package}/bin/rimgo";

One question: why is `"CAP_NET_BIND_SERVICE"` set with `mkIf` in `AmbientCapabilities`, but with `[""]` as default in `CapabilityBoundingSet`? Wouldn't it be easier to use `mkIf` there too, or is there a specific reason for having the `CapabilityBoundingSet=` line in the resulting service file?
