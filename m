From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] teck-programmer: init at 1.1.1
Date: Mon, 19 Apr 2021 09:59:47 +0000
Message-ID: <118228.rc615710691@nixpkgs.nixlore.dev>
In-Reply-To: <118228.rc615321232@nixpkgs.nixlore.dev>
References: <118228@nixpkgs.nixlore.dev> <118228.rc615321232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118228#discussion_r615710691
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/teck-programmer.nix b/nixos/modules/programs/teck-programmer.nix
> @@ -0,0 +1,28 @@
> [...]
> +  config = mkIf cfg.enable {
> +    environment.systemPackages = [ cfg.package ];
> +    services.udev.packages = [
> +      (pkgs.runCommand "teck-udev-rules" { } ''
> +        mkdir -p $out/etc/udev/rules.d
> +        ln -s -t $out/etc/udev/rules.d ${cfg.package}/lib/node_modules/teck-programmer/40-teck.rules
> +      '')
> +    ];

not really at the nodePackages stage. However, I'm thinking I should follow the same recipe as `nitrokey-udev-rules` here so I will rewrite this.
