From: "MangoIV" <MangoIV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fix buildVimPlugin to use pname instead of name
Date: Sun, 02 Oct 2022 16:40:03 +0000
Message-ID: <194065.rc985265022@nixpkgs.nixlore.dev>
In-Reply-To: <194065.rc985256724@nixpkgs.nixlore.dev>
References: <194065@nixpkgs.nixlore.dev> <194065.rc985256724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194065#discussion_r985265022
X-GitHub-Login: MangoIV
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

idk, this is what you proposed in the function in the issue. I don't think we want this mandatory because the version should not be tracked by hand. e.g. I get vimPlugins from flake inputs, I don't wanna change versions every time I update those. 
This is specifically for cases where you don't have an auto-generated plugin. We can have a  different string `"«version-missing»"` though.
