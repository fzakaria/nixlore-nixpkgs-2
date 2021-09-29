From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Pict-rs: add module + package fixes
Date: Wed, 29 Sep 2021 12:36:51 +0000
Message-ID: <139868.rc718466355@nixpkgs.nixlore.dev>
In-Reply-To: <139868.patch.737c2e6367de@nixpkgs.nixlore.dev>
References: <139868@nixpkgs.nixlore.dev> <139868.patch.737c2e6367de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139868#discussion_r718466355
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/pict-rs.nix b/nixos/modules/services/web-apps/pict-rs.nix
> @@ -0,0 +1,45 @@
> [...]
> +with lib;
> +let
> +  cfg = config.services.pict-rs;
> +in
> +{
> +  options.services.pict-rs = {
> +    enable = mkEnableOption "pict-rs server";
> +    imageDirectory = mkOption {

Personally I would call this `stateDir` or `dataDir` for consistency, but that's more opinion than anything. For this application the images are state.
