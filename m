From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.tup: init at 0.7.11
Date: Sat, 29 Jan 2022 23:57:15 +0000
Message-ID: <157205.rc795106021@nixpkgs.nixlore.dev>
In-Reply-To: <157205.patch.11f054c74ac8@nixpkgs.nixlore.dev>
References: <157205@nixpkgs.nixlore.dev> <157205.patch.11f054c74ac8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157205#discussion_r795106021
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/overrides.nix b/pkgs/misc/vim-plugins/overrides.nix
> @@ -643,6 +644,23 @@ self: super: {
> [...]
> +      '';
> +    in
> +    buildVimPluginFrom2Nix {
> +      inherit (tup) pname version src;
> +      preInstall = ''
> +        mkdir vim-plugin && cd vim-plugin
> +        mkdir syntax && cp ../contrib/syntax/tup.vim ./syntax/tup.vim
> +        mkdir ftdetect && cp "${ftdetect}" ./ftdetect/tup.vim

```suggestion
        mkdir -p vim-plugin/syntax vim-plugin/ftdetect 
        cp ../contrib/syntax/tup.vim vim-plugin/syntax/tup.vim
        cp "${ftdetect}" vim-plugin/ftdetect/tup.vim
```
