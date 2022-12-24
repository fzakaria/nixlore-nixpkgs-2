From: "dixslyf" <dixslyf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catppuccin-cursors: unstable-2022-08-23 -> 0.2.0
Date: Sat, 24 Dec 2022 12:02:42 +0000
Message-ID: <207094.rc1056806970@nixpkgs.nixlore.dev>
In-Reply-To: <207094.patch.16efa19a43eb@nixpkgs.nixlore.dev>
References: <207094@nixpkgs.nixlore.dev> <207094.patch.16efa19a43eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207094#discussion_r1056806970
X-GitHub-Login: dixslyf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/catppuccin-cursors/default.nix b/pkgs/data/icons/catppuccin-cursors/default.nix
> @@ -15,60 +13,39 @@ let
> [...]
> -    export HOME="$NIX_BUILD_ROOT"
> -  '';
> -
>    installPhase = ''
> -    runHook preInstall
> -
> -    for output in $outputs; do
> +      for output in $outputs; do

```suggestion
    runHook preInstall
    
    for output in $outputs; do
```

It's recommended to still run the `preInstall` and `postInstall` hooks in case the user wants to override them in their own configuration.
