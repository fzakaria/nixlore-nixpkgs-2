From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/httpd: fix lua paths
Date: Thu, 11 Feb 2021 11:00:55 +0000
Message-ID: <108511.rc574412009@nixpkgs.nixlore.dev>
In-Reply-To: <108511.rc573608887@nixpkgs.nixlore.dev>
References: <108511@nixpkgs.nixlore.dev> <108511.rc573608887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108511#discussion_r574412009
X-GitHub-Login: nagy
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

It was also explained in the commit message, but I have extended the message to include this example.
