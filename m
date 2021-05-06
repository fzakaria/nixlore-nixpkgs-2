From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matrix-dendrite: rename to dendrite
Date: Thu, 06 May 2021 08:23:37 +0000
Message-ID: <121785.rc627188830@nixpkgs.nixlore.dev>
In-Reply-To: <121785.rc627106904@nixpkgs.nixlore.dev>
References: <121785@nixpkgs.nixlore.dev> <121785.rc627106904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121785#discussion_r627188830
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/dendrite.nix b/nixos/modules/services/misc/dendrite.nix
> @@ -1,12 +1,12 @@
>  { config, lib, pkgs, ... }:
>  let
> -  cfg = config.services.matrix-dendrite;
> +  cfg = config.services.dendrite;
>    settingsFormat = pkgs.formats.yaml { };
>    configurationYaml = settingsFormat.generate "dendrite.yaml" cfg.settings;
> -  workingDir = "/var/lib/matrix-dendrite";
> +  workingDir = "/var/lib/dendrite";

Theoretically not, because the paths to `tlsKey` etc. have to be specified manually. However, this will practically break configuration because the module is broken in a way that forces the keys to be within the `workingDir`.
Oh and user data will have to be moved manually as well.

Anyway, I think this is fine because the module has only been around for a few days.
