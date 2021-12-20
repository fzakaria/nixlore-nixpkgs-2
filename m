From: "antonshkurenko" <antonshkurenko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] twingate: init at 1.0.60
Date: Mon, 20 Dec 2021 14:24:46 +0000
Message-ID: <144455.rc772405462@nixpkgs.nixlore.dev>
In-Reply-To: <144455.rc742783234@nixpkgs.nixlore.dev>
References: <144455@nixpkgs.nixlore.dev> <144455.rc742783234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144455#discussion_r772405462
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

@aanderse `/etc/twingate` should be mutable. We save user preferences there
