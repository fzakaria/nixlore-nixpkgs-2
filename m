From: "Rotaerk" <Rotaerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] godot3: refactor, rename from godot, and add mono builds
Date: Sat, 22 Oct 2022 19:48:48 +0000
Message-ID: <177578.rc1002566969@nixpkgs.nixlore.dev>
In-Reply-To: <177578.rc1002526870@nixpkgs.nixlore.dev>
References: <177578@nixpkgs.nixlore.dev> <177578.rc1002526870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177578#discussion_r1002566969
X-GitHub-Login: Rotaerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/godot/default.nix b/pkgs/development/tools/godot/default.nix
> @@ -1,108 +1,136 @@
> [...]
> +
> +    echo "Installing godot binaries."
> +    outbin="$out/$godotBinInstallPath"
> +    mkdir -p "$outbin"
> +    cp -R bin/. "$outbin"
> +    mv "$outbin"/$builtGodotBinNamePattern "$outbin/$installedGodotBinName"
> +
> +    if [ $shouldWrapBinary ]; then

Hmm, are you sure about that?  The `should*` variables are all booleans, and nix converts them to strings such that `true` becomes `"1"` and `false` becomes `""`.  In bash, if you do `if [ 1 ]; then ...; fi`, it's treated as true, and if you do `if [ ]; then ...; fi`, it's treated as false.  So it seems like the nix `toString` implementation for booleans is designed specifically to allow them to be used like this...
