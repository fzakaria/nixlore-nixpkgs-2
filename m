From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] protonvpn-gui, protonvpn-cli: init at 1.0.1, 3.7.2
Date: Mon, 05 Jul 2021 17:06:04 +0000
Message-ID: <129333.rc664056016@nixpkgs.nixlore.dev>
In-Reply-To: <129333.patch.7a55069def00@nixpkgs.nixlore.dev>
References: <129333@nixpkgs.nixlore.dev> <129333.patch.7a55069def00@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129333#discussion_r664056016
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/protonvpn-nm-lib/default.nix b/pkgs/development/python-modules/protonvpn-nm-lib/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +    )
> +    (
> +      substituteAll {
> +        src = ./gi-path-patch.patch;
> +        networkmanager_path = "${networkmanager}/lib/girepository-1.0";
> +      }
> +    )
> +  ];

```suggestion
    (substituteAll {
      src = ./binary-paths.patch;
      path = lib.makeBinPath [ networkmanager pkgs.systemd ncurses xdg-utils ];
    })
    (substituteAll {
      src = ./gi-path-patch.patch;
      networkmanager_path = "${networkmanager}/lib/girepository-1.0";
    })
  ];
```
