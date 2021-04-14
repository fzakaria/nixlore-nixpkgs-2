From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tests.vim: init (moved from vim-utils.nix)
Date: Wed, 14 Apr 2021 22:30:01 +0000
Message-ID: <119467.rc613627719@nixpkgs.nixlore.dev>
In-Reply-To: <119467.patch.d9ce0277aa9a@nixpkgs.nixlore.dev>
References: <119467@nixpkgs.nixlore.dev> <119467.patch.d9ce0277aa9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119467#discussion_r613627719
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/vim-utils.nix b/pkgs/misc/vim-plugins/vim-utils.nix
> @@ -183,13 +184,51 @@ let
> [...]
> +    );
> +    packDir = (packages:
> +      stdenv.mkDerivation {
> +        name = "vim-pack-dir";
> +        src = ./.;
> +        installPhase = lib.concatStringsSep
> +                          "\n"
> +                          (lib.flatten (lib.mapAttrsToList packageLinks packages));

```suggestion
        installPhase = lib.concatStringsSep "\n" (lib.flatten (lib.mapAttrsToList packageLinks packages));
```
