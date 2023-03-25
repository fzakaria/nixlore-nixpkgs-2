From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mesa_23: init at 23.0.1
Date: Sat, 25 Mar 2023 10:00:44 +0000
Message-ID: <217883.rc1148342668@nixpkgs.nixlore.dev>
In-Reply-To: <217883.patch.d8f58908ce0f@nixpkgs.nixlore.dev>
References: <217883@nixpkgs.nixlore.dev> <217883.patch.d8f58908ce0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217883#discussion_r1148342668
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/opengl.nix b/nixos/modules/hardware/opengl.nix
> @@ -69,21 +69,48 @@ in
> [...]
> +          64-bit systems. Used when {option}`driSupport32Bit` is set.
>          '';
>        };
>  
> +      mesaPackage = mkOption {
> +        type = types.package;
> +        default = pkgs.mesa;
> +        example = "pkgs.mesa_23";

```suggestion
        default = pkgs.mesa;
        defaultText = literalExpression "pkgs.mesa";
        example = literalExpression "pkgs.mesa_23";
```
