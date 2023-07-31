From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/{dcgm,prometheus.exporters.dcgm}: init
Date: Mon, 31 Jul 2023 14:39:36 +0000
Message-ID: <246253.rc1279402800@nixpkgs.nixlore.dev>
In-Reply-To: <246253.patch.7e79ed2fed6c@nixpkgs.nixlore.dev>
References: <246253@nixpkgs.nixlore.dev> <246253.patch.7e79ed2fed6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246253#discussion_r1279402800
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/dcgm.nix b/nixos/modules/services/monitoring/dcgm.nix
> @@ -0,0 +1,208 @@
> +{
> +  config,
> +  pkgs,
> +  lib,
> +  ...
> +}:
> +with lib; let

Please avoid `with lib;`.

There's an ongoing effort to get rid of this pattern.

Instead, you can do a toplevel `inherit (lib) mkOption types mdDoc ...` for the most commonly used functions, and prefix the functions you only use once or twice with `lib.`
