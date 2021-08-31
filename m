From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neovim: allow extra Lua packages
Date: Tue, 31 Aug 2021 20:18:26 +0000
Message-ID: <136315.rc699644499@nixpkgs.nixlore.dev>
In-Reply-To: <136315.patch.84774060184b@nixpkgs.nixlore.dev>
References: <136315@nixpkgs.nixlore.dev> <136315.patch.84774060184b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136315#discussion_r699644499
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/utils.nix b/pkgs/applications/editors/neovim/utils.nix
> @@ -110,6 +114,10 @@ let
>            "--set" "GEM_HOME" "${rubyEnv}/${rubyEnv.ruby.gemPath}"
>          ] ++ lib.optionals (binPath != "") [
>            "--suffix" "PATH" ":" binPath
> +        ] ++ lib.optionals (luaEnv != null) [
> +          "--prefix" "LUA_PATH" ";" "${luaEnv}/share/lua/${lua.luaversion}/?.lua"
> +        ] ++ lib.optionals (luaEnv != null) [

you can merge these two
