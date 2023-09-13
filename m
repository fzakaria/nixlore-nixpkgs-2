From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rimgo: init at 1.2.0 & module
Date: Wed, 13 Sep 2023 02:14:46 +0000
Message-ID: <253548.rc1323853458@nixpkgs.nixlore.dev>
In-Reply-To: <253548.rc1320924465@nixpkgs.nixlore.dev>
References: <253548@nixpkgs.nixlore.dev> <253548.rc1320924465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253548#discussion_r1323853458
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/rimgo.nix b/nixos/modules/services/web-apps/rimgo.nix
> @@ -0,0 +1,94 @@
> [...]
> +    literalExpression
> +  ;
> +in {
> +  options.services.rimgo = {
> +    enable = mkEnableOption "rimgo";
> +    package = mkPackageOption pkgs "rimgo" {};
> +    settings = mkOption {
> +      type = with types; attrsOf str;

The way i have it now also adds `port` and `address` as environment variables, which is not really optimal, i think.
I can't `mkDefault` `services.rimgo.settings.PORT` to `cfg.settings.port`, because the freeform part of a submodule can't depend on the defined part without causing infinite recursion.

Also, i had this idea of implementing camelCase like for `services.vaultwarden.config`, but it's probably overkill and generally not really useful, because of the mental overhead of converting UPPER_SNAKE_CASE (from the rimgo docs) to camelCase only to have it converted back.
