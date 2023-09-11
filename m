From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/zeronsd: init module and package
Date: Mon, 11 Sep 2023 18:54:43 +0000
Message-ID: <253610.rc1321954046@nixpkgs.nixlore.dev>
In-Reply-To: <253610.patch.d093ce26be24@nixpkgs.nixlore.dev>
References: <253610@nixpkgs.nixlore.dev> <253610.patch.d093ce26be24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253610#discussion_r1321954046
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/zeronsd.nix b/nixos/modules/services/networking/zeronsd.nix
> @@ -0,0 +1,119 @@
> [...]
> +let
> +  cfg = config.services.zeronsd;
> +  settingsFormat = pkgs.formats.json {};
> +  inherit (lib) mkOption;
> +in {
> +  options.services.zeronsd.enable = lib.mkEnableOption (lib.mdDoc "ZeroNSD");
> +
> +  options.services.zeronsd.servedNetworks = mkOption {

Is there no need to set the settings per network? I would have expected something like `services.zeronsd.networks` which is an attrset of network names and settings. This would also remove the need for a `enable` option as you can just check if it's `{}` in `mkIf`
