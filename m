From: "Rotaerk" <Rotaerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] godot3: refactor, rename from godot, and add mono builds
Date: Mon, 20 Jun 2022 18:05:48 +0000
Message-ID: <177578.rc901911314@nixpkgs.nixlore.dev>
In-Reply-To: <177578.rc901156978@nixpkgs.nixlore.dev>
References: <177578@nixpkgs.nixlore.dev> <177578.rc901156978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177578#discussion_r901911314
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

> No, not really.

Are you saying that having them defined as attributes in the attrset given to mkDerivation does _not_ make them accessible as environment variables within the phases?  Why is it, then, that these derivations actually build, and that when you go to a `nix-shell` or `nix develop` shell, `$binInstallPath` and such resolve?

What what would `rec` accomplish?  Also, could you provide a concrete example of how you would pass these to "inputs"?  I'm guessing you mean `nativeBuildInputs` but I don't know what would happen if you put a string, as opposed to a derivation, in that list.

As for the quoting pattern for `bin`, sure I also prefer putting the entire path in quotes, rather than separately quoting out and binInstallPath.  That was an oversight.  I'll correct it.
