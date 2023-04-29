From: "ony" <ony@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lua.lib: use toLua in generateLuarocksConfig
Date: Sat, 29 Apr 2023 15:02:46 +0000
Message-ID: <227714.rc1181089961@nixpkgs.nixlore.dev>
In-Reply-To: <227714.rc1179655870@nixpkgs.nixlore.dev>
References: <227714@nixpkgs.nixlore.dev> <227714.rc1179655870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227714#discussion_r1181089961
X-GitHub-Login: ony
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lua-modules/lib.nix b/pkgs/development/lua-modules/lib.nix
> @@ -89,58 +90,50 @@ rec {
> [...]
>        externalDepsDirs = map
> -        (x: "'${builtins.toString x}'")
> +        (x: builtins.toString x)
>          (lib.filter (lib.isDerivation) externalDeps);
> -
> -      extraVariablesStr = lib.concatStringsSep "\n "
> -        (lib.mapAttrsToList (k: v: "${k}='${v}';") extraVariables);
>    in ''

At the moment `toLua` can only produce single Lua value and have no configuration to produce Lua content with setting multiple variables. E.g. result of 
```nix
toLua {} { variables = depVariables // extraVariables; }
```
would be something like
```lua
{
  ["variables"] = {
    ["CRYPTO_BINDIR"] = "/nix/store/05qna7girdhnzx38jkhr4yyh7gmnizv3-openssl-3.0.8-bin/bin",
    ["CRYPTO_INCDIR"] = "/nix/store/ggsmy3rwsr6q6ri45ck3jdqnz9cf6dm6-openssl-3.0.8-dev/include",
    ["CRYPTO_LIBDIR"] = "/nix/store/s8vg2h8xzqmjd72f3g3p1jqy2lbbapc6-openssl-3.0.8/lib",
    ["OPENSSL_BINDIR"] = "/nix/store/05qna7girdhnzx38jkhr4yyh7gmnizv3-openssl-3.0.8-bin/bin",
    ["OPENSSL_INCDIR"] = "/nix/store/ggsmy3rwsr6q6ri45ck3jdqnz9cf6dm6-openssl-3.0.8-dev/include",
    ["OPENSSL_LIBDIR"] = "/nix/store/s8vg2h8xzqmjd72f3g3p1jqy2lbbapc6-openssl-3.0.8/lib"
  }
}
```

And I'm not that familiar with Lua to know how to turn table value into bindings for local/global variables via Lua code.
