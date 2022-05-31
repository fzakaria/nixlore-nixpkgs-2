From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lokinet: init at 0.9.9
Date: Tue, 31 May 2022 14:30:24 +0000
Message-ID: <175335.rc885715664@nixpkgs.nixlore.dev>
In-Reply-To: <175335.patch.69e1e00ebbdf@nixpkgs.nixlore.dev>
References: <175335@nixpkgs.nixlore.dev> <175335.patch.69e1e00ebbdf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175335#discussion_r885715664
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/lokinet.nix b/nixos/modules/services/networking/lokinet.nix
> @@ -0,0 +1,144 @@
> [...]
> +        User = "lokinet";
> +        DynamicUser = true;
> +        StateDirectory = "lokinet";
> +        WorkingDirectory = cfg.dataDir;
> +        AmbientCapabilities = [ "cap_net_admin" "cap_net_bind_service" ];
> +        ExecStart = "${cfg.package}/bin/lokinet ${cfg.dataDir}/lokinet.ini";
> +        Restart = "always";
> +        RestartSec = "5s";

Some hardening wouldn't hurt.
