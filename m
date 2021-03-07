From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim-qt-unwrapped: init at 2.16.1
Date: Sun, 07 Mar 2021 20:09:43 +0000
Message-ID: <115356.rc589081193@nixpkgs.nixlore.dev>
In-Reply-To: <115356.patch.da4647f5aba0@nixpkgs.nixlore.dev>
References: <115356@nixpkgs.nixlore.dev> <115356.patch.da4647f5aba0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115356#discussion_r589081193
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/neovim-qt.nix b/pkgs/applications/editors/neovim/neovim-qt.nix
> @@ -0,0 +1,45 @@
> [...]
> +  ]);
> +
> +  nativeBuildInputs = [ cmake doxygen ];
> +
> +  preCheck = ''
> +    # The GUI tests require a running X server, disable them
> +    sed -i ../test/CMakeLists.txt \
> +      -e '/^add_xtest_gui/d'

```suggestion
    sed -i ../test/CMakeLists.txt -e '/^add_xtest_gui/d'
```
