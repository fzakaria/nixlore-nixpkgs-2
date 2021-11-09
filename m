From: "antonshkurenko" <antonshkurenko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] twingate: init at 1.0.60
Date: Tue, 09 Nov 2021 15:56:17 +0000
Message-ID: <144455.rc745757951@nixpkgs.nixlore.dev>
In-Reply-To: <144455.rc742783234@nixpkgs.nixlore.dev>
References: <144455@nixpkgs.nixlore.dev> <144455.rc742783234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144455#discussion_r745757951
X-GitHub-Login: antonshkurenko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/twingate.nix b/nixos/modules/services/networking/twingate.nix
> @@ -0,0 +1,83 @@
> [...]
> +    environment.systemPackages = [ cfg.package ]; # for the CLI
> +    systemd.packages = [ cfg.package ];
> +
> +    system.activationScripts.twingate = stringAfter ["etc"] ''
> +      mkdir -p '/etc/twingate'
> +
> +      cp -r -n ${cfg.package}/etc/twingate/. /etc/twingate/
> +    '';

1) Regarding copying every time: it's done on purpose
2) Regarding config.json: it isn't basically a config, we'd like to fill through nix files. Maybe in future, but for now it's more a static data, which shouldn't be changed a lot
