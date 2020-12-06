From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/navidrome: init module and test
Date: Sun, 06 Dec 2020 02:14:06 +0000
Message-ID: <106008.rc536935355@nixpkgs.nixlore.dev>
In-Reply-To: <106008.patch.f78a7f1820e6@nixpkgs.nixlore.dev>
References: <106008@nixpkgs.nixlore.dev> <106008.patch.f78a7f1820e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106008#discussion_r536935355
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/navidrome.nix b/nixos/modules/services/audio/navidrome.nix
> @@ -0,0 +1,66 @@
> [...]
> +let
> +  cfg = config.services.navidrome;
> +in {
> +  options = {
> +    services.navidrome = {
> +      enable = mkEnableOption pkgs.navidrome.meta.description;
> +      settings = mkOption rec {
> +        type = types.attrs;

Have you thought about using `(pkgs.fotmats.json {}).type` here instead? See https://github.com/NixOS/nixpkgs/blob/e7fe577d9803885d1191c6612b95c246cb605dde/nixos/doc/manual/development/settings-options.xml for a reference.
