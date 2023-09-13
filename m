From: "Lord-Valen" <Lord-Valen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rimgo: init at 1.2.0 & module
Date: Wed, 13 Sep 2023 03:02:24 +0000
Message-ID: <253548.rc1323876959@nixpkgs.nixlore.dev>
In-Reply-To: <253548.rc1320924465@nixpkgs.nixlore.dev>
References: <253548@nixpkgs.nixlore.dev> <253548.rc1320924465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253548#discussion_r1323876959
X-GitHub-Login: Lord-Valen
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

I don't think there is any rule against it. And if there was, I'd probably be annoyed. The settings pattern is there so users can put in whatever values are necessary without having to modify the module. I don't see why the relaxed nature of it shouldn't extend to us *and* mean that non-camelCase is available since that's what rimgo calls for.
