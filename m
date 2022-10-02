From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fix buildVimPlugin to use pname instead of name
Date: Sun, 02 Oct 2022 18:40:00 +0000
Message-ID: <194065.rc985279166@nixpkgs.nixlore.dev>
In-Reply-To: <194065.rc985256724@nixpkgs.nixlore.dev>
References: <194065@nixpkgs.nixlore.dev> <194065.rc985256724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194065#discussion_r985279166
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/build-vim-plugin.nix b/pkgs/applications/editors/vim/plugins/build-vim-plugin.nix
> @@ -9,7 +9,8 @@
>  
>  rec {
>    buildVimPlugin = attrs@{
> -    name ? "${attrs.pname}-${attrs.version}",
> +    pname,
> +    version ? "«version-missing»",

> I get vimPlugins from flake inputs, I don't wanna change versions every time I update those.

Ha interesting, I was wondering how you were building your plugins. 
version ? "«version-missing»" triggers a `store path '8hb43ah1gc5vkqyxzln2j1739lyf8rbm-vimplugin-vim-fugitive-«version-missing»' contains illegal character ''`.

> I don't wanna change versions every time I update those.

you dont have to, do you ? `version = "master"` or you can set it from the flake input src. Are your dotfiles public ?
