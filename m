From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim-qt-unwrapped: init at 2.16.1
Date: Sun, 07 Mar 2021 20:08:43 +0000
Message-ID: <115356.rc589081067@nixpkgs.nixlore.dev>
In-Reply-To: <115356.patch.da4647f5aba0@nixpkgs.nixlore.dev>
References: <115356@nixpkgs.nixlore.dev> <115356.patch.da4647f5aba0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115356#discussion_r589081067
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/qt.nix b/pkgs/applications/editors/neovim/qt.nix
> @@ -1,79 +1,38 @@
> [...]
> +  '' else ''
> +    makeWrapper '${unwrapped}/bin/nvim-qt' "$out/bin/nvim-qt" \
> +      --prefix PATH : "${neovim}/bin"
> +
> +    # link .desktop file
> +    mkdir -p "$out/share/pixmaps"
> +    ln -s '${unwrapped}/share/applications' "$out/share/applications"
> +    ln -s '${unwrapped}/share/pixmaps/nvim-qt.png' "$out/share/pixmaps/nvim-qt.png"

```suggestion
    mkdir -p $out/share/pixmaps
    ln -s ${unwrapped}/share/applications $out/share/applications
    ln -s ${unwrapped}/share/pixmaps/nvim-qt.png $out/share/pixmaps/nvim-qt.png
```
