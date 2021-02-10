From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/httpd: fix lua paths
Date: Wed, 10 Feb 2021 10:21:41 +0000
Message-ID: <108511.rc573608887@nixpkgs.nixlore.dev>
In-Reply-To: <108511.patch.7c121e60c562@nixpkgs.nixlore.dev>
References: <108511@nixpkgs.nixlore.dev> <108511.patch.7c121e60c562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108511#discussion_r573608887
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/apache-httpd/default.nix b/nixos/modules/services/web-servers/apache-httpd/default.nix
> @@ -126,10 +126,17 @@ let
> [...]
> +    in
> +  ''
>      <IfModule mod_lua.c>
> -      LuaPackageCPath ${cfg.package.lua5}/lib/lua/${cfg.package.lua5.lua.luaversion}/?.so
> -      LuaPackagePath  ${cfg.package.lua5}/share/lua/${cfg.package.lua5.lua.luaversion}/?.lua
> +      LuaPackageCPath ${cfg.package.lua5}/lib/lua/${luaversion}/?.so
> +      LuaPackagePath  ${cfg.package.lua5}/share/lua/${luaversion}/?.lua
>      </IfModule>

I think we had some refactoring. There is no lua version that has a lua attribute.
Just make it unconditional: `cfg.package.lua5.luaversion`
