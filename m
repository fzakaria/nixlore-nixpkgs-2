From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] twingate: init at 1.0.60
Date: Thu, 04 Nov 2021 12:21:56 +0000
Message-ID: <144455.rc742783234@nixpkgs.nixlore.dev>
In-Reply-To: <144455.patch.acf17b3b4b2d@nixpkgs.nixlore.dev>
References: <144455@nixpkgs.nixlore.dev> <144455.patch.acf17b3b4b2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144455#discussion_r742783234
X-GitHub-Login: aanderse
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

You don't need most of the files included in `${cfg.package}/etc/twingate`. And even if you did, you wouldn't want to copy over them every time.

```suggestion
    environment.etc."twingate/config.json".source = (pkgs.formats.json {}).generate "config.json" cfg.settings;
```
