From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catppuccin-cursors: unstable-2022-08-23 -> 0.2.0
Date: Sun, 25 Dec 2022 05:51:22 +0000
Message-ID: <207094.rc1056904265@nixpkgs.nixlore.dev>
In-Reply-To: <207094.patch.16efa19a43eb@nixpkgs.nixlore.dev>
References: <207094@nixpkgs.nixlore.dev> <207094.patch.16efa19a43eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207094#discussion_r1056904265
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/catppuccin-cursors/default.nix b/pkgs/data/icons/catppuccin-cursors/default.nix
> @@ -15,58 +13,40 @@ let
> [...]
>          mkdir -p "$iconsDir"
> -
>          # Convert to kebab case with the first letter of each word capitalized
>          local variant=$(sed 's/\([A-Z]\)/-\1/g' <<< "$output")
>          local variant=''${variant^}
> -
> -        cp -r dist/Catppuccin-"$variant"-Cursors "$iconsDir"
> +        unzip cursors/Catppuccin-"$variant"-Cursors.zip -d "$iconsDir"

I'd say there's really no point in these newline removals -- it doesn't make it look any cleaner, IMO. Let me know if you think otherwise.
