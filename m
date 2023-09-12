From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rimgo: init at 1.2.0 & module
Date: Tue, 12 Sep 2023 16:56:12 +0000
Message-ID: <253548.rc1323323941@nixpkgs.nixlore.dev>
In-Reply-To: <253548.rc1320924465@nixpkgs.nixlore.dev>
References: <253548@nixpkgs.nixlore.dev> <253548.rc1320924465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253548#discussion_r1323323941
X-GitHub-Login: alois31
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

It should be possible to use the `submodule` type with `freeformType` to make it possible to have free-form settings with a type-checked subset. I'm not familiar with it, but there's a bunch of examples in nixpkgs already.
