From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xonsh: Add wrapper
Date: Wed, 28 Jun 2023 17:03:35 +0000
Message-ID: <240246.rc1245519937@nixpkgs.nixlore.dev>
In-Reply-To: <240246.patch.0fab94a84469@nixpkgs.nixlore.dev>
References: <240246@nixpkgs.nixlore.dev> <240246.patch.0fab94a84469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240246#discussion_r1245519937
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/xonsh.nix b/nixos/modules/programs/xonsh.nix
> @@ -28,7 +28,7 @@ in
>          type = types.package;
>          default = pkgs.xonsh;
>          defaultText = literalExpression "pkgs.xonsh";
> -        example = literalExpression "pkgs.xonsh.override { configFile = \"/path/to/xonshrc\"; }";
> +        example = literalExpression "pkgs.xonsh.override { extraPackages = ps: [ ps.requests ]; }";

```suggestion
        example = literalExpression "pkgs.xonsh.override { extraPackages = ps: with ps; [ requests ]; }";
```
