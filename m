From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] initrd: Opt-in bare bones systemd-based initrd
Date: Mon, 28 Mar 2022 18:34:41 +0000
Message-ID: <164943.rc836731523@nixpkgs.nixlore.dev>
In-Reply-To: <164943.rc831192987@nixpkgs.nixlore.dev>
References: <164943@nixpkgs.nixlore.dev> <164943.rc831192987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164943#discussion_r836731523
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/systemd-types.nix b/nixos/lib/systemd-types.nix
> @@ -0,0 +1,30 @@
> [...]
> +  units = with types;
> +    attrsOf (submodule ({ name, config, ... }: {
> +      options = concreteUnitOptions;
> +      config = { unit = mkDefault (systemdUtils.lib.makeUnit name config); };
> +    }));
> +
> +  services = with types; attrsOf (submodule [ { options = serviceOptions; } unitConfig serviceConfig ]);
> +  initrdServices = with types; attrsOf (submodule [ { options = serviceOptions; } unitConfig initrdServiceConfig ]);

This is still relevant
