From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] godot3: refactor, rename from godot, and add mono builds
Date: Sat, 22 Oct 2022 16:37:31 +0000
Message-ID: <177578.rc1002526870@nixpkgs.nixlore.dev>
In-Reply-To: <177578.r1152054570@nixpkgs.nixlore.dev>
References: <177578@nixpkgs.nixlore.dev> <177578.r1152054570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177578#discussion_r1002526870
X-GitHub-Login: winterqt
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

This should be reflected everywhere the `if [ $var ]` pattern is used.

```suggestion
    if [ -n "$shouldWrapBinary" ]; then
```
