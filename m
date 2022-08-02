From: "Rotaerk" <Rotaerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] godot3: refactor, rename from godot, and add mono builds
Date: Tue, 02 Aug 2022 22:23:44 +0000
Message-ID: <177578.rc936074373@nixpkgs.nixlore.dev>
In-Reply-To: <177578.rc935028009@nixpkgs.nixlore.dev>
References: <177578@nixpkgs.nixlore.dev> <177578.rc935028009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177578#discussion_r936074373
X-GitHub-Login: Rotaerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/godot/default.nix b/pkgs/development/tools/godot/default.nix
> @@ -1,103 +1,146 @@
> [...]
> +      mkdir -p "$dev"
> +      cp -R modules/gdnative/include "$dev"
> +    fi
>  
> -    mkdir -p "$man/share/man/man6"
> -    cp misc/dist/linux/godot.6 "$man/share/man/man6/"
> +    if [ $shouldInstallManual ]; then
> +      echo "Installing godot manual."

By that do you mean you don't think it should be optional?  The `shouldInstallManual` variable is currently overridden to false for the export-templates.nix derivation.  Of the 4 `shouldInstall` variables, the only one left true for the export-templates is `shouldInstallBin`.

The original derivation for `export-templates.nix`, before I made any changes, avoided installing the shortcut, the headers, and the manual when building export templates.  I'm not sure _why_ it was done, but I didn't want to change that.  This is why I originally factored the installation of binaries, shortcut, headers, and manual into self contained steps that could be explicitly listed by overriding derivations, and then changed into hard-coded steps toggled by booleans per your suggestion.
