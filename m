From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] monica: init at 4.0.0 & nixos-module
Date: Sat, 08 Apr 2023 19:30:11 +0000
Message-ID: <224212.rc1161149017@nixpkgs.nixlore.dev>
In-Reply-To: <224212.rc1155218410@nixpkgs.nixlore.dev>
References: <224212@nixpkgs.nixlore.dev> <224212.rc1155218410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224212#discussion_r1161149017
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/monica.nix b/nixos/modules/services/web-apps/monica.nix
> @@ -0,0 +1,470 @@
> [...]
> +        filteredConfig = lib.converge (lib.filterAttrsRecursive (_: v: ! elem v [{} null])) cfg.config;
> +        monicaEnv = pkgs.writeText "monica.env" (monicaEnvVars filteredConfig);
> +      in ''
> +        # error handling
> +        set -euo pipefail
> +
> +        # set permissions
> +        umask 077

I mean https://www.freedesktop.org/software/systemd/man/systemd.exec.html#UMask=
