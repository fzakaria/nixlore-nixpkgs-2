From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] neovim: generate init.lua by default
Date: Mon, 23 Oct 2023 21:58:51 +0000
Message-ID: <222907.rc1369305939@nixpkgs.nixlore.dev>
In-Reply-To: <222907.patch.3900aae850f4@nixpkgs.nixlore.dev>
References: <222907@nixpkgs.nixlore.dev> <222907.patch.3900aae850f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222907#discussion_r1369305939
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

`neovimLuaRcContent ? ""` makes more sense because we want to call nvim with `-u` even if neovimLuaRcContent is empty because it makes neovim more deterministic by ignoring user config when `wrapRc` is true.
