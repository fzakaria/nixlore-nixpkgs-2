From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eclipse-mat: init at 1.10.0.20200225
Date: Sun, 28 Jun 2020 17:58:09 +0000
Message-ID: <91700.rc446679592@nixpkgs.nixlore.dev>
In-Reply-To: <91700.patch.f1d45b6be7b6@nixpkgs.nixlore.dev>
References: <91700@nixpkgs.nixlore.dev> <91700.patch.f1d45b6be7b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91700#discussion_r446679592
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/eclipse-mat/default.nix b/pkgs/development/tools/eclipse-mat/default.nix
> @@ -0,0 +1,84 @@
> [...]
> +    # Create wrapper script.  Pass -configuration to store settings in ~/.eclipse-mat/<version>
> +    makeWrapper $out/mat/MemoryAnalyzer $out/bin/eclipse-mat \
> +      --prefix PATH : ${jdk}/bin \
> +      --prefix LD_LIBRARY_PATH : ${stdenv.lib.makeLibraryPath ([ glib gtk3 libXtst webkitgtk ])} \
> +      --prefix XDG_DATA_DIRS : "$GSETTINGS_SCHEMAS_PATH" \
> +      --add-flags "-configuration \$HOME/.eclipse-mat/''${version}/configuration"
> +
> +

```suggestion
```
