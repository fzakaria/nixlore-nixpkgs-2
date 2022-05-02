From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenv/check-meta: add a warning for maintainerless derivations
Date: Mon, 02 May 2022 20:06:34 +0000
Message-ID: <170992.rc863152040@nixpkgs.nixlore.dev>
In-Reply-To: <170992.patch.3a34b6c820b1@nixpkgs.nixlore.dev>
References: <170992@nixpkgs.nixlore.dev> <170992.patch.3a34b6c820b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170992#discussion_r863152040
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/config.nix b/pkgs/top-level/config.nix
> @@ -50,6 +50,18 @@ let
>        '';
>      };
>  
> +    showDerivationWarnings = mkOption {
> +      type = types.bool;
> +      default = false;

```suggestion
      type = types.enum [ "hasNoMaintainers" ];
      default = [ ];
```

maybe as a enum so users could pick which warnings they want shown
