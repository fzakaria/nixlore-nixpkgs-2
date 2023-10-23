From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] neovim: generate init.lua by default
Date: Mon, 23 Oct 2023 21:57:25 +0000
Message-ID: <222907.rc1369304878@nixpkgs.nixlore.dev>
In-Reply-To: <222907.patch.3900aae850f4@nixpkgs.nixlore.dev>
References: <222907@nixpkgs.nixlore.dev> <222907.patch.3900aae850f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222907#discussion_r1369304878
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/wrapper.nix b/pkgs/applications/editors/neovim/wrapper.nix
> @@ -30,13 +30,23 @@ let
> [...]
> +  # we can not have both, a lua and a vimL init file, at least one needs to be
> +  # null
> +  assert isNull neovimRcContent || isNull neovimLuaRcContent;
> +
>    let
>  
> +    selectLua = isNull neovimRcContent;
> +    rcContent = if !selectLua then "source ${writeText "init.vim" neovimRcContent}"

rcContent should always be neovimLuaRcContent AND `source "init.vim" with neovimRcContent` (order might matter, I would put lua first because I expect it to become the default) this way we dont break existing setups by ignoring the viml content
