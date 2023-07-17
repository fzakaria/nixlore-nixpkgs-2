From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] 4d-minesweeper: init at 2.0
Date: Mon, 17 Jul 2023 21:36:42 +0000
Message-ID: <244054.rc1265927487@nixpkgs.nixlore.dev>
In-Reply-To: <244054.patch.d15df7a01f38@nixpkgs.nixlore.dev>
References: <244054@nixpkgs.nixlore.dev> <244054.patch.d15df7a01f38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244054#discussion_r1265927487
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/4d-minesweeper/default.nix b/pkgs/games/4d-minesweeper/default.nix
> @@ -0,0 +1,88 @@
> [...]
> +    # expects the template-file at .../templates/3.2.3.stable/linux_x11_64_release
> +    # with 3.2.3 being the version of godot.
> +    mkdir -p $HOME/.local/share/godot
> +    ln -s ${godot-export-templates}/share/godot/templates $HOME/.local/share/godot
> +    mkdir -p $out/bin/4d-minesweeper
> +    cd source/
> +    godot-headless --export "Linux/X11" $out/bin/4d-minesweeper/4d-minesweeper
> +    runHook postBuild

```suggestion
    runHook preBuild

    # Cannot create file '/homeless-shelter/.config/godot/projects/...'
    export HOME=$TMPDIR
    
    # Link the export-templates to the expected location. The --export commands
    # expects the template-file at .../templates/3.2.3.stable/linux_x11_64_release
    # with 3.2.3 being the version of godot.
    mkdir -p $HOME/.local/share/godot
    ln -s ${godot-export-templates}/share/godot/templates $HOME/.local/share/godot
    
    mkdir -p $out/bin/4d-minesweeper
    cd source/
    godot-headless --export "Linux/X11" $out/bin/4d-minesweeper/4d-minesweeper

    runHook postBuild
```

just some formatting nitpicks
