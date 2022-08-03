From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] godot3: refactor, rename from godot, and add mono builds
Date: Wed, 03 Aug 2022 23:53:49 +0000
Message-ID: <177578.rc937226108@nixpkgs.nixlore.dev>
In-Reply-To: <177578.rc935027394@nixpkgs.nixlore.dev>
References: <177578@nixpkgs.nixlore.dev> <177578.rc935027394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177578#discussion_r937226108
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/godot/default.nix b/pkgs/development/tools/godot/default.nix
> @@ -1,103 +1,146 @@
> [...]
>  
>    installPhase = ''
> -    mkdir -p "$out/bin"
> -    cp bin/godot.* $out/bin/godot
> +    runHook preInstall
> +
> +    if [ $shouldInstallBin ]; then
> +      echo "Installing godot binaries."

We don't need to illuminate every repetition. There needs to be a good middle ground and especially we should not overwrite special nixos variables like $out or the other ouputs.
