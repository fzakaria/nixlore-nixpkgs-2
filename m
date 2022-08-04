From: "Rotaerk" <Rotaerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] godot3: refactor, rename from godot, and add mono builds
Date: Thu, 04 Aug 2022 01:39:26 +0000
Message-ID: <177578.rc937273561@nixpkgs.nixlore.dev>
In-Reply-To: <177578.rc935027394@nixpkgs.nixlore.dev>
References: <177578@nixpkgs.nixlore.dev> <177578.rc935027394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177578#discussion_r937273561
X-GitHub-Login: Rotaerk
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

I've kept the variable for this, but renamed it from $bin to $outbin in case something else is using $bin.
