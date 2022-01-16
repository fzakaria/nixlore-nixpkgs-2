From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ethercalc: new package and service
Date: Sun, 16 Jan 2022 20:15:51 +0000
Message-ID: <155252.rc785489378@nixpkgs.nixlore.dev>
In-Reply-To: <155252.rc785487140@nixpkgs.nixlore.dev>
References: <155252@nixpkgs.nixlore.dev> <155252.rc785487140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155252#discussion_r785489378
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/ethercalc.nix b/nixos/modules/services/web-apps/ethercalc.nix
> @@ -0,0 +1,47 @@
> [...]
> +with lib;
> +
> +let
> +  cfg = config.services.ethercalc;
> +in {
> +  options = {
> +    services.ethercalc = {
> +      enable = mkEnableOption "ethercalc, an online collaborative spreadsheet server (persistent state will be maintained under <filename>/var/lib/ethercalc</filename>)";

This comment serves a further purpose: ethercalc can also use a redis serve for storing its state. By mentioning this directory, we're making it clear that this is just a simple, first usable version of the service description, where we fall back to the plain files store.
