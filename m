From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: bundle treesitter parsers
Date: Sun, 23 Apr 2023 13:23:16 +0000
Message-ID: <227159.rc1174580775@nixpkgs.nixlore.dev>
In-Reply-To: <227159.rc1172741438@nixpkgs.nixlore.dev>
References: <227159@nixpkgs.nixlore.dev> <227159.rc1172741438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227159#discussion_r1174580775
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/default.nix b/pkgs/applications/editors/neovim/default.nix
> @@ -119,7 +121,18 @@ in
> [...]
> +    '' + lib.concatStrings (lib.mapAttrsToList
> +      (language: src: ''
> +        ln -s \
> +          ${tree-sitter.buildGrammar {
> +            inherit language src;
> +            version = "neovim-${version}";
> +          }}/parser \
> +          $out/lib/nvim/parser/${language}.so

IIUC that's where the cmake file installs to: https://github.com/neovim/neovim/blob/f17bb4f41102ecec7989bc4c14c626dc595e2f0b/cmake.deps/cmake/TreesitterParserCMakeLists.txt#L19

Also dundar's PR checked for `nvim/parser`, and `$out/share/nvim/runtime/parser` might not have worked: https://github.com/neovim/neovim/pull/22923/files#diff-1f1596d636df8da9babb14a7e4f135458df238e66dcccb4bee2a002eda13ac68R39
