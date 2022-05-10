From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nodePackages: cleanup overrides and add meta.mainProgram to many packages
Date: Tue, 10 May 2022 22:56:44 +0000
Message-ID: <171863.rc869738464@nixpkgs.nixlore.dev>
In-Reply-To: <171863.patch.31673e9aeea9@nixpkgs.nixlore.dev>
References: <171863@nixpkgs.nixlore.dev> <171863.patch.31673e9aeea9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171863#discussion_r869738464
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/default.nix b/pkgs/development/node-packages/default.nix
> @@ -8,49 +8,35 @@ let
>      inherit pkgs nodejs;
>      inherit (stdenv.hostPlatform) system;
>    };
> -  self = super // {
> +  addMainPrograms = lib.mapAttrs (pkgName: mainProgram:
> +    super.${pkgName}.override (oldAttrs: {
> +      meta = oldAttrs.meta // { inherit mainProgram; };
> +    })

Can you merge this with the other commit to make the history less noisy?
