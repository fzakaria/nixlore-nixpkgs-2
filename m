From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/pounce: init module
Date: Mon, 18 Nov 2024 13:39:54 +0000
Message-ID: <163862.rc1846605314@nixpkgs.nixlore.dev>
In-Reply-To: <163862.patch.73f40c4a81fe@nixpkgs.nixlore.dev>
References: <163862@nixpkgs.nixlore.dev> <163862.patch.73f40c4a81fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163862#discussion_r1846605314
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pounce.nix b/nixos/modules/services/networking/pounce.nix
> @@ -0,0 +1,195 @@
> [...]
> +      package = mkOption {
> +        type = types.package;
> +        default = pkgs.pounce;
> +        defaultText = literalExpression "pkgs.pounce";
> +        description = ''
> +          Set version of pounce package to use.
> +        '';
> +      };

```suggestion
      package = mkPackageOption pkgs "pounce" { };
```
