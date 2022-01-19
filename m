From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] wg-netmanager: init at 0.3.6
Date: Wed, 19 Jan 2022 21:23:25 +0000
Message-ID: <155149.rc788148111@nixpkgs.nixlore.dev>
In-Reply-To: <155149.patch.4a110a242396@nixpkgs.nixlore.dev>
References: <155149@nixpkgs.nixlore.dev> <155149.patch.4a110a242396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155149#discussion_r788148111
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wg-netmanager.nix b/nixos/modules/services/networking/wg-netmanager.nix
> @@ -0,0 +1,49 @@
> [...]
> +  cfg = config.services.wg-netmanager;
> +in
> +{
> +
> +  options = {
> +    services.wg-netmanager = {
> +      enable = mkEnableOption "Wireguard network manager";
> +      package = mkOption {

This `package` option seems to have no effect, as you use `${pkgs.wg-netmanager}` directly below.

If there is no alternative implementation I would just drop it.

Otherwise if you want to keep it and have an effect. You should change `${pkgs.wg-netmanager}` `${cfg.package}` in the service definition.
