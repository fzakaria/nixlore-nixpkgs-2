From: "Rotaerk" <Rotaerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] godot3: refactor, rename from godot, and add mono builds
Date: Tue, 02 Aug 2022 22:13:41 +0000
Message-ID: <177578.rc936069166@nixpkgs.nixlore.dev>
In-Reply-To: <177578.rc935027394@nixpkgs.nixlore.dev>
References: <177578@nixpkgs.nixlore.dev> <177578.rc935027394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177578#discussion_r936069166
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

So instead of this:
```sh
bin="$out/$binInstallPath"
mkdir -p "$bin"
cp -R bin/. "$bin"
mv "$bin"/$builtGodotBinNamePattern "$bin/$installedGodotBinName"
```
You'd rather I do this?
```sh
mkdir -p "$out/$binInstallPath"
cp -R bin/. "$out/$binInstallPath"
mv "$out/$binInstallPath"/$builtGodotBinNamePattern "$out/$binInstallPath/$installedGodotBinName"
```
I'm not clear on why ... Seems like unnecessary repetition...
