From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rosenpass: refactor, add module and test
Date: Wed, 27 Sep 2023 21:42:02 +0000
Message-ID: <254813.rc1339252051@nixpkgs.nixlore.dev>
In-Reply-To: <254813.rc1337547010@nixpkgs.nixlore.dev>
References: <254813@nixpkgs.nixlore.dev> <254813.rc1337547010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254813#discussion_r1339252051
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/rosenpass.nix b/nixos/modules/services/networking/rosenpass.nix
> @@ -0,0 +1,220 @@
> [...]
> +with lib; let
> +  cfg = config.services.rosenpass;
> +  opt = options.services.rosenpass;
> +  settingsFormat = pkgs.formats.toml { };
> +in
> +{
> +  options.services.rosenpass = with types; {
> +    enable = mkEnableOption "Rosenpass";

Last thing I heard from the docs people was to still use it to make backports easy.
