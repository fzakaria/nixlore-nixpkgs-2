From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.awesome-wm-widgets: init at a83ba6ff7
Date: Sun, 22 Aug 2021 14:13:03 +0000
Message-ID: <135272.rc693508480@nixpkgs.nixlore.dev>
In-Reply-To: <135272.patch.9d7a084116cd@nixpkgs.nixlore.dev>
References: <135272@nixpkgs.nixlore.dev> <135272.patch.9d7a084116cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135272#discussion_r693508480
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/lua-packages.nix b/pkgs/top-level/lua-packages.nix
> @@ -46,6 +47,11 @@ let
>        };
>      });
>  
> +  widgetInstallPhase = pname: ''
> +     mkdir -p $out/lib/lua/${lua.luaversion}/
> +      cp -r . $out/lib/lua/${lua.luaversion}/${pname}/
> +      printf "package.path = '$out/lib/lua/${lua.luaversion}/?/init.lua;' ..  package.path\nreturn require((...) .. '.init')\n" > $out/lib/lua/${lua.luaversion}/${pname}.lua
> +    '';

```suggestion
     mkdir -p $out/lib/lua/${lua.luaversion}/
     cp -r . $out/lib/lua/${lua.luaversion}/${pname}/
     echo "package.path = '$out/lib/lua/${lua.luaversion}/?/init.lua;' ..  package.path\nreturn require((...) .. '.init')" > $out/lib/lua/${lua.luaversion}/${pname}.lua
   '';
```
