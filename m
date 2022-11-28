From: "jdbaldry" <jdbaldry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] osquery: re-init at 5.5.1
Date: Mon, 28 Nov 2022 17:40:48 +0000
Message-ID: <201562.rc1033847330@nixpkgs.nixlore.dev>
In-Reply-To: <201562.rc1029440098@nixpkgs.nixlore.dev>
References: <201562@nixpkgs.nixlore.dev> <201562.rc1029440098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201562#discussion_r1033847330
X-GitHub-Login: jdbaldry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/osquery/default.nix b/nixos/modules/services/monitoring/osquery/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +      example = {
> +        config_refresh = "10";
> +      };
> +      type = with types; submodule {
> +        freeformType = attrsOf str;
> +        options = {
> +          database_path = mkOption {
> +            default = "/var/osquery/osquery.db";

I'm not sure about this, I don't see much usage of `lib.mkDefault` in other modules. Users can override the defaults just by setting them as I do in the test in `nixos/tests/osquery.nix`.
