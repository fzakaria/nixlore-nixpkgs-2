From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] neovim: generate init.lua by default
Date: Mon, 23 Oct 2023 22:04:40 +0000
Message-ID: <222907.rc1369309785@nixpkgs.nixlore.dev>
In-Reply-To: <222907.rc1369305939@nixpkgs.nixlore.dev>
References: <222907@nixpkgs.nixlore.dev> <222907.rc1369305939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222907#discussion_r1369309785
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/wrapper.nix b/pkgs/applications/editors/neovim/wrapper.nix
> @@ -30,13 +30,23 @@ let
>      # set to false if you want to control where to save the generated config
>      # (e.g., in ~/.config/init.vim or project/.nvimrc)
>      , wrapRc ? true
> -    , neovimRcContent ? ""
> +    , neovimRcContent ? null
> +    , neovimLuaRcContent ? null

some bikeshedding: the `neovim` prefix in `neovimLuaRcContent` looks redundant since it's a neovim argument already. I know it's consistent with my previous choice neovimRcContent and that I am basically critisizing myself but normally few users would have used it, it's not documented so we could imagine deprecating "neovimRcContent" (I would do it in another PR) so dont let that stop you from choosing another name. at first I had though `initLua` but this is not the full initLua, parts of it is going to be generated + it might source the viml. I guess `luaRcContent` would be fine ? what do you think ?
