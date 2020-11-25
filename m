From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/autoUpgrade: add flake support
Date: Wed, 25 Nov 2020 07:19:23 +0000
Message-ID: <89416.rc530152704@nixpkgs.nixlore.dev>
In-Reply-To: <89416.patch.c9daa81eff92@nixpkgs.nixlore.dev>
References: <89416@nixpkgs.nixlore.dev> <89416.patch.c9daa81eff92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89416#discussion_r530152704
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/auto-upgrade.nix b/nixos/modules/tasks/auto-upgrade.nix
> @@ -82,11 +102,23 @@ let cfg = config.system.autoUpgrade; in
> [...]
> +    assertions = [{
> +      assertion = !((cfg.channel != null) && (cfg.flake != null));
> +      message = ''
> +        The options 'system.autoUpgrade.channels' and 'system.autoUpgrade.flake' cannot both be set.
> +      '';
> +    }];
> +
> +    system.autoUpgrade.flags = [ "--no-build-output" ]

`--no-build-output` is not valid when using flakes
https://github.com/NixOS/nixpkgs/pull/104870
