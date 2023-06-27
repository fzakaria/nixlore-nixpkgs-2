From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/fastnetmon-advanced: init
Date: Tue, 27 Jun 2023 19:58:04 +0000
Message-ID: <231065.rc1244282096@nixpkgs.nixlore.dev>
In-Reply-To: <231065.rc1190244784@nixpkgs.nixlore.dev>
References: <231065@nixpkgs.nixlore.dev> <231065.rc1190244784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231065#discussion_r1244282096
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/fastnetmon-advanced.nix b/nixos/modules/services/networking/fastnetmon-advanced.nix
> @@ -0,0 +1,248 @@
> [...]
> +        SupplementaryGroups = [ "fastnetmon" ];
> +        ExecStart = "${pkgs.fastnetmon-advanced}/bin/fnm-gobgpd -f /run/fastnetmon/gobgpd.conf --sdnotify";
> +        ExecReload = "${pkgs.fastnetmon-advanced}/bin/fnm-gobgpd -r";
> +        DynamicUser = true;
> +        AmbientCapabilities = "cap_net_bind_service";
> +      };
> +    };
> +  })

fastnetmon-advanced has upgraded its bundled gobgp version to 3.12 (so finally 3.x!). We could check if the latest 3.x works as well.
