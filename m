From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rshim for Nvidia BlueField
Date: Fri, 12 May 2023 17:02:28 +0000
Message-ID: <231481.rc1192611458@nixpkgs.nixlore.dev>
In-Reply-To: <231481.patch.5435eaaa4d34@nixpkgs.nixlore.dev>
References: <231481@nixpkgs.nixlore.dev> <231481.patch.5435eaaa4d34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231481#discussion_r1192611458
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/rshim.nix b/nixos/modules/services/misc/rshim.nix
> @@ -0,0 +1,97 @@
> +{ config, lib, pkgs, ... }:
> +
> +let
> +  cfg = config.services.rshim;
> +
> +  rshimCommand = [ "${cfg.package}/bin/rshim" ]

you should use `escapeShellArguments`
