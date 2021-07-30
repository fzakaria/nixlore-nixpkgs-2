From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Add NordVPN Package and Module
Date: Fri, 30 Jul 2021 17:39:30 +0000
Message-ID: <132082.rc680116480@nixpkgs.nixlore.dev>
In-Reply-To: <132082.patch.5c87dcdc0be1@nixpkgs.nixlore.dev>
References: <132082@nixpkgs.nixlore.dev> <132082.patch.5c87dcdc0be1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132082#discussion_r680116480
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nordvpn.nix b/nixos/modules/services/networking/nordvpn.nix
> @@ -0,0 +1,79 @@
> [...]
> +        ExecStart = "${cfg.package}/bin/nordvpnd";
> +        NonBlocking = "true";
> +        KillMode = "process";
> +        Restart = "on-failure";
> +        RestartSec = "5";
> +        Group = "nordvpn";
> +      };
> +    };

You can just use the upstream units that are provided with the package, for the most part.

```suggestion
    systemd.packages = [ cfg.package ];
    systemd.sockets.nordvpnd.wantedBy = [ "sockets.target" ];

    systemd.services.nordvpnd = {
      wantedBy = ["default.target"];

      path = with pkgs; [
        iptables
        iproute2
        sysctl
      ];

      preStart = ''
        cp -r ${cfg.package}/var/lib/nordvpn/* /var/lib/nordvpn/
        cp ${pkgs.openvpn}/bin/openvpn /var/lib/nordvpn/openvpn
      '';

      serviceConfig = {
        ExecStart = "${cfg.package}/bin/nordvpnd";
        StateDirectory = "nordvpn";
      };
    };
```
