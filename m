From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tempo: 1.1.0 -> 1.4.1, add NixOS module
Date: Fri, 08 Jul 2022 18:58:03 +0000
Message-ID: <178254.rc917069894@nixpkgs.nixlore.dev>
In-Reply-To: <178254.rc917065819@nixpkgs.nixlore.dev>
References: <178254@nixpkgs.nixlore.dev> <178254.rc917065819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178254#discussion_r917069894
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/tracing/tempo.nix b/nixos/modules/services/tracing/tempo.nix
> @@ -0,0 +1,68 @@
> [...]
> +        ExecStart = "${pkgs.tempo}/bin/tempo --config.file=${conf}";
> +        DynamicUser = true;
> +        Restart = "always";
> +        ProtectSystem = "full";
> +        DevicePolicy = "closed";
> +        NoNewPrivileges = true;
> +        WorkingDirectory = "/var/lib/tempo";
> +        StateDirectory = "tempo";

This is already better than upstream: https://github.com/grafana/tempo/blob/main/tools/packaging/tempo.service
