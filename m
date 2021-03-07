From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim-qt-unwrapped: init at 2.16.1
Date: Sun, 07 Mar 2021 20:09:13 +0000
Message-ID: <115356.rc589081133@nixpkgs.nixlore.dev>
In-Reply-To: <115356.patch.da4647f5aba0@nixpkgs.nixlore.dev>
References: <115356@nixpkgs.nixlore.dev> <115356.patch.da4647f5aba0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115356#discussion_r589081133
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/qt.nix b/pkgs/applications/editors/neovim/qt.nix
> @@ -1,79 +1,38 @@
> [...]
> +  version = unwrapped.version;
> +  buildCommand = if stdenv.isDarwin then ''
> +    mkdir -p $out/Applications
> +    cp -r ${unwrapped}/bin/nvim-qt.app $out/Applications
> +
> +    chmod -R a+w "$out/Applications/nvim-qt.app/Contents/MacOS"
> +    wrapProgram "$out/Applications/nvim-qt.app/Contents/MacOS/nvim-qt" \
> +      --prefix PATH : "${neovim}/bin"

```suggestion
    chmod -R a+w $out/Applications/nvim-qt.app/Contents/MacOS
    wrapProgram $out/Applications/nvim-qt.app/Contents/MacOS/nvim-qt \
      --prefix PATH : ${neovim}/bin
```
