From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/sourcehut: init
Date: Tue, 30 Mar 2021 16:50:06 +0000
Message-ID: <113244.rc604268401@nixpkgs.nixlore.dev>
In-Reply-To: <113244.patch.6c4a9c6c6eec@nixpkgs.nixlore.dev>
References: <113244@nixpkgs.nixlore.dev> <113244.patch.6c4a9c6c6eec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113244#discussion_r604268401
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/sourcehut/default.nix b/nixos/modules/services/misc/sourcehut/default.nix
> @@ -0,0 +1,200 @@
> [...]
> +with lib;
> +let
> +  cfg = config.services.sourcehut;
> +  cfgIni = cfg.settings;
> +  settingsFormat = pkgs.formats.ini { };
> +
> +  # Specialized python containing all the modules
> +  python = pkgs.sourcehut.python.withPackages (ps: with ps; [

This looks like it's the python that is actually used. That's confusing. That's why I suggest removing it or renaming it to `defaultPython`.
