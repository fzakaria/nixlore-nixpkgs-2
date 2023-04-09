From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pufferpanel: init
Date: Sun, 09 Apr 2023 00:28:15 +0000
Message-ID: <225274.rc1161173888@nixpkgs.nixlore.dev>
In-Reply-To: <225274.patch.4bbe09068aef@nixpkgs.nixlore.dev>
References: <225274@nixpkgs.nixlore.dev> <225274.patch.4bbe09068aef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225274#discussion_r1161173888
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/pufferpanel.nix b/nixos/modules/services/misc/pufferpanel.nix
> @@ -0,0 +1,621 @@
> [...]
> +    LD_LIBRARY_PATH = lib.makeLibraryPath cfg.systemLibraries;
> +  };
> +
> +  writeEnvironmentFile = vars:
> +    pkgs.writeText "pufferpanel-environment" (lib.generators.toKeyValue { } vars);
> +  environmentFiles = lib.optional (cfg.environmentFile != null) cfg.environmentFile ++ [
> +    (writeEnvironmentFile (libraries // options))
> +  ];

There's already an option for this, `systemd.services.*.environment`.
