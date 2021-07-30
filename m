From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Add NordVPN Package and Module
Date: Fri, 30 Jul 2021 19:03:24 +0000
Message-ID: <132082.rc680161334@nixpkgs.nixlore.dev>
In-Reply-To: <132082.rc680116844@nixpkgs.nixlore.dev>
References: <132082@nixpkgs.nixlore.dev> <132082.rc680116844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132082#discussion_r680161334
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nordvpn.nix b/nixos/modules/services/networking/nordvpn.nix
> @@ -0,0 +1,79 @@
> [...]
> +let
> +  cfg = config.services.nordvpn;
> +in {
> +  options = {
> +    services.nordvpn = {
> +      enable = mkEnableOption "nordvpn";
> +
> +      package = mkOption {

If a package is configurable (different feature flags, versions, etc...) it is a great idea to add this option. If there are no options at all, maybe overlays are what you really want. Your call.
