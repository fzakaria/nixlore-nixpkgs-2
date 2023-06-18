From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/dconf: support generating from attrs
Date: Sun, 18 Jun 2023 16:10:44 +0000
Message-ID: <234615.rc1233332454@nixpkgs.nixlore.dev>
In-Reply-To: <234615.patch.038d78d4ce9f@nixpkgs.nixlore.dev>
References: <234615@nixpkgs.nixlore.dev> <234615.patch.038d78d4ce9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234615#discussion_r1233332454
X-GitHub-Login: jtojnar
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

Should not this be `$out/etc/dconf/db`?
