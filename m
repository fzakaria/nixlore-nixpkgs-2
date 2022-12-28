From: "m-bdf" <m-bdf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-monitored: init + nixos module
Date: Wed, 28 Dec 2022 02:05:15 +0000
Message-ID: <207108.rc1058013521@nixpkgs.nixlore.dev>
In-Reply-To: <207108.patch.5dddc10db996@nixpkgs.nixlore.dev>
References: <207108@nixpkgs.nixlore.dev> <207108.patch.5dddc10db996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207108#discussion_r1058013521
X-GitHub-Login: m-bdf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/nix-monitored.nix b/nixos/modules/programs/nix-monitored.nix
> @@ -0,0 +1,37 @@
> [...]
> +        This package can be selected with `which -a nix`.
> +      '';
> +      default = pkgs.nix;
> +      defaultText = literalExpression "pkgs.nix";
> +    };
> +  };
> +
> +  config = lib.mkIf config.nix.monitored.enable {

```suggestion
  config = lib.mkIf cfg.enable {
```
