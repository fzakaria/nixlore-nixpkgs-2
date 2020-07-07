From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/autoUpgrade: add flake support
Date: Tue, 07 Jul 2020 09:15:13 +0000
Message-ID: <89416.rc450723425@nixpkgs.nixlore.dev>
In-Reply-To: <89416.patch.c9daa81eff92@nixpkgs.nixlore.dev>
References: <89416@nixpkgs.nixlore.dev> <89416.patch.c9daa81eff92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89416#discussion_r450723425
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/auto-upgrade.nix b/nixos/modules/tasks/auto-upgrade.nix
> @@ -82,11 +98,23 @@ let cfg = config.system.autoUpgrade; in
> [...]
> -      [ "--no-build-output" ]
> -      ++ (if cfg.channel == null
> -          then [ "--upgrade" ]
> -          else [ "-I" "nixpkgs=${cfg.channel}/nixexprs.tar.xz" ]);
> +    assertions = [{
> +      assertion = !((cfg.channel != null) && (cfg.flake != null));
> +      message = ''
> +        Updating nixos with the use of flakes cannot use channels.

Probably better to be explicit, e.g. `The options 'system.autoUpgrade.channels' and 'system.autoUpgrade.flake' cannot both be set.`.
