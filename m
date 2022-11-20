From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] playerctl: add daemon service
Date: Sun, 20 Nov 2022 23:18:53 +0000
Message-ID: <200654.rc1027372180@nixpkgs.nixlore.dev>
In-Reply-To: <200654.patch.14422223df36@nixpkgs.nixlore.dev>
References: <200654@nixpkgs.nixlore.dev> <200654.patch.14422223df36@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200654#discussion_r1027372180
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/playerctld.nix b/nixos/modules/services/desktops/playerctld.nix
> @@ -0,0 +1,35 @@
> [...]
> +        Type = "exec";
> +        ExecStart = "${cfg.package}/bin/playerctld";
> +      };
> +    };
> +  };
> +
> +  meta = { maintainers = with lib.maintainers; [ aacebedo ]; };
> +

```suggestion
    environment.systemPackages = [ cfg.package ];

    systemd.user.services.playerctld = {
      description = "Playerctld daemon to track media player activity";
      wantedBy = [ "multi-user.target" ];

      serviceConfig = {
        Type = "exec";
        ExecStart = "${cfg.package}/bin/playerctld";
      };
    };
  };

  meta = { maintainers = with lib.maintainers; [ aacebedo ]; };
```
