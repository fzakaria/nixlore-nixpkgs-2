From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/httpd: fix lua paths
Date: Wed, 10 Feb 2021 15:26:03 +0000
Message-ID: <108511.rc573823397@nixpkgs.nixlore.dev>
In-Reply-To: <108511.rc573608887@nixpkgs.nixlore.dev>
References: <108511@nixpkgs.nixlore.dev> <108511.rc573608887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108511#discussion_r573823397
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

I just tested it out and I dont see anything changed.
What I mean, why this patch is needed is the following: 

Lets say you have this nixos config:
```nix
{
  services.httpd = {
      enable = true;
      package = pkgs.apacheHttpd.override {
        luaSupport = true;
        lua5 = pkgs.lua5_3.withPackages (ps: with ps; [ luafilesystem ] );
      };
    };
}
```

Here I say that I want to have my apache to use a lua packaged with the
`luafilesystem` module so that I can `require` that in scripts to render my http
responses. There, the set that gets assigned to `lua5 ` does not have a
`luaversion` attribute, rather it has a `lua` attribute wherein lies a
`luaversion` attribute. If I dont package additional modules, then I dont have
that `lua` attribute in between and rather directly have to use `luaversion`
directly.

So as far as I tell the code is still needed. Please correct me if I am wrong.

I guess I can make it a bit shorter by saying something like:

```nix
luaversion = (cfg.package.lua5.lua.luaversion or cfg.package.lua5.luaversion);
```
