From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nginxModules: make single packages overridable; nginxModules.lua: 0.10.15 -> 0.10.22
Date: Thu, 22 Dec 2022 09:33:01 +0000
Message-ID: <206814.rc1055263181@nixpkgs.nixlore.dev>
In-Reply-To: <206814.patch.58abb21bbe7f@nixpkgs.nixlore.dev>
References: <206814@nixpkgs.nixlore.dev> <206814.patch.58abb21bbe7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206814#discussion_r1055263181
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/nginx/modules.nix b/pkgs/servers/http/nginx/modules.nix
> @@ -226,19 +257,33 @@ let self = {
> [...]
> +      export LUAJIT_INC="$(realpath ${luajit}/include/luajit-*)"
> +
> +      # make source directory writable to allow generating src/ngx_http_lua_autoconf.h
> +      lua_src=$TMPDIR/lua-src
> +      cp -r "${src}/" "$lua_src"
> +      chmod -R +w "$lua_src"
> +      patch -p1 -d $lua_src -i ${nginx-1-23-patch}
> +      export configureFlags="''${configureFlags/"${src}"/"$lua_src"}"

```suggestion
      export configureFlags="''${configureFlags//"${src}"/"$lua_src"}"
```

Just in case?
