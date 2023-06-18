From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/dconf: support generating from attrs
Date: Sun, 18 Jun 2023 19:20:49 +0000
Message-ID: <234615.rc1233363057@nixpkgs.nixlore.dev>
In-Reply-To: <234615.rc1233332454@nixpkgs.nixlore.dev>
References: <234615@nixpkgs.nixlore.dev> <234615.rc1233332454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234615#discussion_r1233363057
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/dconf.nix b/nixos/modules/programs/dconf.nix
> @@ -1,55 +1,58 @@
> [...]
> -    environment.etc.dconf = mkIf (cfg.profiles != {} || cfg.packages != []) {
> -      source = cfgDir;
> +    environment.etc.dconf = lib.mkIf (cfg.packages != [ ]) {
> +      source = pkgs.symlinkJoin {
> +        name = "dconf-system-config";
> +        paths = map (x: "${x}/etc/dconf") cfg.packages;
> +        nativeBuildInputs = [ (lib.getBin pkgs.dconf) ];
> +        postBuild = "dconf update $out/db";

It's $out/db since it's the source of etc.dconf.
