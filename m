From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/btrbk: add module and test
Date: Mon, 21 Jun 2021 22:05:36 +0000
Message-ID: <127479.rc655734691@nixpkgs.nixlore.dev>
In-Reply-To: <127479.rc654978864@nixpkgs.nixlore.dev>
References: <127479@nixpkgs.nixlore.dev> <127479.rc654978864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127479#discussion_r655734691
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/btrbk.nix b/nixos/modules/services/backup/btrbk.nix
> @@ -0,0 +1,221 @@
> [...]
> +      )
> +    )
> +  ;
> +  addDefaults = settings: { backend = "btrfs-progs-sudo"; } // settings;
> +  mkConfigFile = settings: lib.concatStringsSep "\n" (attr2Lines (addDefaults settings));
> +  configTest = name: settings:
> +    let
> +      configFile = pkgs.writeText "btrbk-${name}.conf" (mkConfigFile settings);

Basically, here you're evaluating `mkConfigFile` (with the loop and all) twice for each config file, while you could, I think, evaluate it only once. Not at all important though
