From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rimgo: init at 1.2.0 & module
Date: Tue, 12 Sep 2023 16:49:31 +0000
Message-ID: <253548.rc1323316632@nixpkgs.nixlore.dev>
In-Reply-To: <253548.rc1320524982@nixpkgs.nixlore.dev>
References: <253548@nixpkgs.nixlore.dev> <253548.rc1320524982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253548#discussion_r1323316632
X-GitHub-Login: alois31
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

`AmbientCapabilities` are additional permissions, and having `CAP_NET_BIND_SERVICE` is required to bind to a low-numbered port. `CapabilityBoundingSet` is a restriction: having the empty string here means that the service cannot obtain any new capabilities, no matter how; not having the option at all does not apply any restriction, thus weakening the sandbox (you can also check this out in `systemd-analyze security`).
