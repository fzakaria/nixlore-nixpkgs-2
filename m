From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] prismlauncher: add unwrapped packages
Date: Fri, 19 May 2023 16:37:47 +0000
Message-ID: <229918.rc1199162081@nixpkgs.nixlore.dev>
In-Reply-To: <229918.patch.26dda3c45ebd@nixpkgs.nixlore.dev>
References: <229918@nixpkgs.nixlore.dev> <229918.patch.26dda3c45ebd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229918#discussion_r1199162081
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/prismlauncher/default.nix b/pkgs/games/prismlauncher/default.nix
> @@ -46,51 +33,29 @@ stdenv.mkDerivation rec {
> [...]
> +    [
> +      qtbase
> +      zlib
> +      quazip
> +      ghc_filesystem
> +      tomlplusplus
> +    ]
> +    ++ lib.optional gamemodeSupport gamemode;

```suggestion
  buildInputs = [
    qtbase
    zlib
    quazip
    ghc_filesystem
    tomlplusplus
  ] ++ lib.optional gamemodeSupport gamemode;
```
