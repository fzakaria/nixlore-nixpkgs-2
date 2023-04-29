From: "ony" <ony@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lua.lib: use toLua in generateLuarocksConfig
Date: Sat, 29 Apr 2023 16:48:44 +0000
Message-ID: <227714.rc1181101856@nixpkgs.nixlore.dev>
In-Reply-To: <227714.rc1179655870@nixpkgs.nixlore.dev>
References: <227714@nixpkgs.nixlore.dev> <227714.rc1179655870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227714#discussion_r1181101856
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

Added configuration `asBindings` for `toLua` and lifted all calls to top expression. Note that comments no longer present in generated `luarocks-config.lua`. E.g. for `nix build '.#luaPackages.cqueues'` I get now:

```lua
external_deps_dirs = {
  "/nix/store/yrb14jdd2wh1xrzz4vlbsdn21vkvimsd-wrap-lua-hook",
  "/nix/store/kp355cm1wyv8dbx6rq79n823iarrq061-luarocks-3.9.1",
  "/nix/store/pi7ca6hpy4g82l96f9d8yk2k69q9wr0l-lua-5.2.4",
  "/nix/store/ggsmy3rwsr6q6ri45ck3jdqnz9cf6dm6-openssl-3.0.8-dev"
}
local_cache = ""
rocks_subdir = "cqueues-20200726-0-rocks"
rocks_trees = {
  {
    ["name"] = "current",
    ["rocks_dir"] = "current",
    ["root"] = "/nix/store/3bfvabk59yp30apbvsmnf1cq2ks9cswb-lua20200726.52-cqueues-20200726-0"
  }
}
variables = {
  ["CRYPTO_BINDIR"] = "/nix/store/05qna7girdhnzx38jkhr4yyh7gmnizv3-openssl-3.0.8-bin/bin",
  ["CRYPTO_INCDIR"] = "/nix/store/ggsmy3rwsr6q6ri45ck3jdqnz9cf6dm6-openssl-3.0.8-dev/include",
  ["CRYPTO_LIBDIR"] = "/nix/store/s8vg2h8xzqmjd72f3g3p1jqy2lbbapc6-openssl-3.0.8/lib",
  ["OPENSSL_BINDIR"] = "/nix/store/05qna7girdhnzx38jkhr4yyh7gmnizv3-openssl-3.0.8-bin/bin",
  ["OPENSSL_INCDIR"] = "/nix/store/ggsmy3rwsr6q6ri45ck3jdqnz9cf6dm6-openssl-3.0.8-dev/include",
  ["OPENSSL_LIBDIR"] = "/nix/store/s8vg2h8xzqmjd72f3g3p1jqy2lbbapc6-openssl-3.0.8/lib"
}



```

P.S. They are in separate 2 commits. So feel free to merge from commit 25f8a3f2763ac89f5124176627b22181d883a053 if you think this pushes `toLua` too far in territory of writing Lua pre-processor in Nix.
P.P.S. I used `asBindings` since we might want to use `toLua { bindings = { x = 42; }; } (mkLuaInline "x*2")` generating `(function () local x = 42; return (x*2); end)()` or alike.
