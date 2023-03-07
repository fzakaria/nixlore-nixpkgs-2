From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nexttrace: init at 1.1.3
Date: Tue, 07 Mar 2023 20:19:14 +0000
Message-ID: <218771.rc1128537988@nixpkgs.nixlore.dev>
In-Reply-To: <218771.patch.5e651fe37e98@nixpkgs.nixlore.dev>
References: <218771@nixpkgs.nixlore.dev> <218771.patch.5e651fe37e98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218771#discussion_r1128537988
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/nexttrace.nix b/nixos/modules/programs/nexttrace.nix
> @@ -0,0 +1,42 @@
> [...]
> +      package = mkOption {
> +        type = types.package;
> +        default = pkgs.nexttrace;
> +        defaultText = literalExpression "pkgs.nexttrace";
> +        description = lib.mdDoc ''
> +          The package to use.
> +        '';
> +      };

```suggestion
      package = mkPackageOptionMD pkgs "nexttrace" { };
```
