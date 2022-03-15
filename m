From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.vim-colorschemes: add overlay to address hash issue
Date: Tue, 15 Mar 2022 05:16:28 +0000
Message-ID: <157622.rc826588664@nixpkgs.nixlore.dev>
In-Reply-To: <157622.patch.c33278809927@nixpkgs.nixlore.dev>
References: <157622@nixpkgs.nixlore.dev> <157622.patch.c33278809927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157622#discussion_r826588664
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -846,6 +846,16 @@ self: super: {
>      dependencies = with self; [ vim-maktaba ];
>    });
>  
> +  # Due to case-sensitivety issues, the hash differs on Darwin systems, see:
> +  # https://github.com/NixOS/nixpkgs/issues/157609
> +  vim-colorschemes = super.vim-colorschemes.overrideAttrs (old: {
> +    src = old.src.overrideAttrs (srcOld: {
> +      postFetch = srcOld.postFetch + lib.optionalString (!stdenv.isDarwin) ''

```suggestion
      postFetch = (srcOld.postFetch or "") + lib.optionalString (!stdenv.isDarwin) ''
```
