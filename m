From: "athre0z" <athre0z@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ida-free: init at 8.2
Date: Mon, 13 Feb 2023 12:50:45 +0000
Message-ID: <216145.rc1104428750@nixpkgs.nixlore.dev>
In-Reply-To: <216145.patch.1ecafc1a7a4c@nixpkgs.nixlore.dev>
References: <216145@nixpkgs.nixlore.dev> <216145.patch.1ecafc1a7a4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216145#discussion_r1104428750
X-GitHub-Login: athre0z
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/ida-free/default.nix b/pkgs/development/tools/analysis/ida-free/default.nix
> @@ -0,0 +1,114 @@
> [...]
> +    for bb in ida64 assistant; do
> +      patchelf --set-interpreter $(cat $NIX_CC/nix-support/dynamic-linker) $IDADIR/$bb
> +    done
> +
> +    wrapProgram \
> +      $IDADIR/ida64 \
> +      --set LD_LIBRARY_PATH "$IDADIR:${ldLibraryPath}" \
> +      --set QT_PLUGIN_PATH "$IDADIR/plugins/platforms"

Also need to `wrapProgram` the `assistant` executable to make the help work (IDC doc etc).

```suggestion
    for bb in ida64 assistant; do
      patchelf --set-interpreter $(cat $NIX_CC/nix-support/dynamic-linker) $IDADIR/$bb
      wrapProgram \
        $IDADIR/$bb \
        --set LD_LIBRARY_PATH "$IDADIR:${ldLibraryPath}" \
        --set QT_PLUGIN_PATH "$IDADIR/plugins/platforms"
    done
```
