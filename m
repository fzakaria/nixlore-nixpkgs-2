From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] godot3: refactor, rename from godot, and add mono builds
Date: Mon, 20 Jun 2022 12:53:45 +0000
Message-ID: <177578.rc901630631@nixpkgs.nixlore.dev>
In-Reply-To: <177578.rc901156978@nixpkgs.nixlore.dev>
References: <177578@nixpkgs.nixlore.dev> <177578.rc901156978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177578#discussion_r901630631
X-GitHub-Login: SuperSandro2000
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

> defined outside of passthru makes them accessible within the phases as environment variables.

No, not really. Either `rec` could be used or they are moved into inputs which is the cheapest of the three.


Also we don't need quoting since $out and $bin cannot have spaces.

```bash
install -Dm 755 bin/. -t $out/${self.binInstallPath}
mv $bin/${builtGodotBinNamePattern} $bin/${installedGodotBinName}
```

and even if we quoting the variables we can quote the slash, too: ``bin="$out/${self.binInstallPath}"``
