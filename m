From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.sqlite-lua: fix postPatch substituting nonexistent file
Date: Tue, 07 Sep 2021 01:00:32 +0000
Message-ID: <136942.rc703110648@nixpkgs.nixlore.dev>
In-Reply-To: <136942.patch.2f73bd77ed03@nixpkgs.nixlore.dev>
References: <136942@nixpkgs.nixlore.dev> <136942.patch.2f73bd77ed03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136942#discussion_r703110648
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/overrides.nix b/pkgs/misc/vim-plugins/overrides.nix
> @@ -476,9 +476,14 @@ self: super: {
> [...]
>    sqlite-lua = super.sqlite-lua.overrideAttrs (old: {
> -    postPatch = ''
> -      substituteInPlace lua/sql/defs.lua \
> -        --replace "vim.g.sql_clib_path or" "vim.g.sql_clib_path or '${sqlite.out}/lib/libsqlite3.so' or"
> +    postPatch = let
> +      libsqlite =
> +        if stdenv.isDarwin
> +        then "${sqlite.out}/lib/libsqlite3.dylib"

you can use stdenv.hostPlatform.extensions.sharedLibrary instead.
