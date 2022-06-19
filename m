From: "Rotaerk" <Rotaerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] godot3: refactor, rename from godot, and add mono builds
Date: Sun, 19 Jun 2022 23:18:54 +0000
Message-ID: <177578.rc901170369@nixpkgs.nixlore.dev>
In-Reply-To: <177578.rc901156978@nixpkgs.nixlore.dev>
References: <177578@nixpkgs.nixlore.dev> <177578.rc901156978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177578#discussion_r901170369
X-GitHub-Login: Rotaerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/godot/default.nix b/pkgs/development/tools/godot/default.nix
> @@ -65,39 +83,76 @@ stdenv.mkDerivation rec {
> [...]
> +
> +  installBinStep = ''
> +    runHook preInstallBin
> +
> +    bin="$out"/"$binInstallPath"
> +    mkdir -p "$bin"
> +    cp -R bin/. "$bin"
> +    mv "$bin"/$builtGodotBinNamePattern "$bin/$installedGodotBinName"

The fact that `binInstallPath`, `builtGodotBinNamePattern`, and `installedGodotBinName` are defined outside of passthru makes them accessible within the phases as environment variables.  I _could_ rewrite these as:
```sh
bin="$out"/"${self.binInstallPath}"
mkdir -p "$bin"
cp -R bin/. "$bin"
mv "$bin"/${self.builtGodotBinNamePattern} "$bin/${self.installedGodotBinName}"
```
but I don't see any value in doing so.
