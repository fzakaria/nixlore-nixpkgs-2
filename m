From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimPlugins.minimap-vim: init at 2021-01-04
Date: Fri, 29 Jan 2021 16:50:18 +0000
Message-ID: <111150.rc566955693@nixpkgs.nixlore.dev>
In-Reply-To: <111150.patch.c07cd112beea@nixpkgs.nixlore.dev>
References: <111150@nixpkgs.nixlore.dev> <111150.patch.c07cd112beea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111150#discussion_r566955693
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/overrides.nix b/pkgs/misc/vim-plugins/overrides.nix
> @@ -243,6 +243,15 @@ self: super: {
> [...]
>    });
>  
> +  minimap-vim = super.minimap-vim.overrideAttrs(old: {
> +    preFixup = ''
> +      substituteInPlace $out/share/vim-plugins/minimap-vim/plugin/minimap.vim --replace "code-minimap" \
> +      "${code-minimap}/bin/code-minimap"
> +      substituteInPlace $out/share/vim-plugins/minimap-vim/bin/minimap_generator.sh --replace "code-minimap" \
> +      "${code-minimap}/bin/code-minimap"

```suggestion
      substituteInPlace $out/share/vim-plugins/minimap-vim/plugin/minimap.vim \
        --replace "code-minimap" "${code-minimap}/bin/code-minimap"
      substituteInPlace $out/share/vim-plugins/minimap-vim/bin/minimap_generator.sh \
        --replace "code-minimap" "${code-minimap}/bin/code-minimap"
```

We might want to use wrapProgram.
