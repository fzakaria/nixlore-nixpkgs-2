From: "ngerstle" <ngerstle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/keycloak: init module
Date: Sat, 04 Jul 2020 14:09:47 +0000
Message-ID: <91734.rc449776360@nixpkgs.nixlore.dev>
In-Reply-To: <91734.rc446895314@nixpkgs.nixlore.dev>
References: <91734@nixpkgs.nixlore.dev> <91734.rc446895314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91734#discussion_r449776360
X-GitHub-Login: ngerstle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/keycloak.nix b/nixos/modules/services/web-apps/keycloak.nix
> @@ -0,0 +1,71 @@
> [...]
> +let
> +  cfg = config.services.keycloak;
> +in {
> +  options = {
> +    services.keycloak = {
> +      enable = mkEnableOption "Keycloak identity and access server";
> +
> +      package = mkOption {

While a package option isn't necessary, I've found it a bit easier for people to grasp/use than overlays, and not uncommon in modules.
I'd prefer to keep it, for the time being..
