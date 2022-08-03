From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] godot3: refactor, rename from godot, and add mono builds
Date: Wed, 03 Aug 2022 23:55:44 +0000
Message-ID: <177578.rc937226900@nixpkgs.nixlore.dev>
In-Reply-To: <177578.rc935028009@nixpkgs.nixlore.dev>
References: <177578@nixpkgs.nixlore.dev> <177578.rc935028009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177578#discussion_r937226900
X-GitHub-Login: SuperSandro2000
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

I don't think we need an option if it is only used once. We should append it in the package to postInstall and remove this.
