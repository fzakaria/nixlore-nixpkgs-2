From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catppuccin-cursors: unstable-2022-08-23 -> 0.2.0
Date: Tue, 10 Jan 2023 04:22:49 +0000
Message-ID: <207094.rc1065321324@nixpkgs.nixlore.dev>
In-Reply-To: <207094.patch.16efa19a43eb@nixpkgs.nixlore.dev>
References: <207094@nixpkgs.nixlore.dev> <207094.patch.16efa19a43eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207094#discussion_r1065321324
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/catppuccin-cursors/default.nix b/pkgs/data/icons/catppuccin-cursors/default.nix
> @@ -61,7 +46,7 @@ stdenvNoCC.mkDerivation {
>          local variant=$(sed 's/\([A-Z]\)/-\1/g' <<< "$output")
>          local variant=''${variant^}
> 
> -        cp -r dist/Catppuccin-"$variant"-Cursors "$iconsDir"
> +        unzip cursors/Catppuccin-"$variant"-Cursors.zip -d "$iconsDir"

Maybe this would be better (or at least cleaner) as:
```suggestion
        unzip "cursors/Catppuccin-$variant-Cursors.zip" -d "$iconsDir"
```

cc @PlayerNameHere who wrote it this way originally
