From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.vim-markdown-composer: init at 2020-08-15
Date: Wed, 04 Nov 2020 21:33:40 +0000
Message-ID: <102824.rc517643933@nixpkgs.nixlore.dev>
In-Reply-To: <102824.patch.0c7318a22de0@nixpkgs.nixlore.dev>
References: <102824@nixpkgs.nixlore.dev> <102824.patch.0c7318a22de0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102824#discussion_r517643933
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/overrides.nix b/pkgs/misc/vim-plugins/overrides.nix
> @@ -468,6 +468,36 @@ self: super: {
> [...]
> +
> +    propagatedBuildInputs = [ vim-markdown-composer-bin ];
> +
> +    preFixup = ''
> +      substituteInPlace "$out"/share/vim-plugins/vim-markdown-composer-git-*/after/ftplugin/markdown/composer.vim \
> +        --replace "let l:args = [s:plugin_root . '/target/release/markdown-composer']" \
> +        "let l:args = ['${vim-markdown-composer-bin}/bin/markdown-composer']"
> +    '';

```suggestion
  vim-markdown-composer =
  let
    vim-markdown-composer-bin = rustPlatform.buildRustPackage rec {
      pname = "vim-markdown-composer-bin";
      inherit (super.vim-markdown-composer) src version;

      cargoSha256 = "kE3ZIth/1883ZNAEJ6wCV+5YQ7PtNgvdApVOxwGtzNg=";
    };
  in super.vim-markdown-composer.overrideAttrs(oldAttrs: rec {
    propagatedBuildInputs = [ vim-markdown-composer-bin ];

    preFixup = ''
      substituteInPlace "$out"/share/vim-plugins/vim-markdown-composer-*/after/ftplugin/markdown/composer.vim \
        --replace "let l:args = [s:plugin_root . '/target/release/markdown-composer']" \
        "let l:args = ['${vim-markdown-composer-bin}/bin/markdown-composer']"
    '';
```
