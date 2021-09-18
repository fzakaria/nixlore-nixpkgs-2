From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package SILE with a different Lua interpreter
Date: Sat, 18 Sep 2021 14:30:20 +0000
Message-ID: <138420.c922295794@nixpkgs.nixlore.dev>
In-Reply-To: <138420@nixpkgs.nixlore.dev>
References: <138420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138420#issuecomment-922295794
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nix makes it easy for users to override the Lua version used in packages with a thing we call an ["overlay"](https://nixos.org/manual/nixpkgs/unstable/#chap-overlays). So for NixOS users for example:

```nix
    environment.systemPackages = with pkgs; [
      (sile.override { lua = lua5_4; })
    ]
```

The fact Nixpkgs' default is `lua5_2` is a legacy issue. It is totally up to you whether you'd wish to make `lua5_4` or LuaJIT sile's default. We can also make `sile` part of `luaPackages` here:

https://github.com/NixOS/nixpkgs/blob/d3677c2220c6f43fc1069db7789cb40fc7026808/pkgs/top-level/lua-packages.nix#L70-L75

And when people will `nix search nixpkgs sile` they will see:

```
luaPackages.sile (= lua5_2Packages.sile)
lua5_2Packages.sile
lua5_3Packages.sile
lua5_4Packages.sile
lua5_1Packages.sile
luajitPackages.sile
sile (= luaPackagess.sile)
```

But that's a little bit overwhelming IMO. We can also do this:

```diff
diff --git i/pkgs/top-level/all-packages.nix w/pkgs/top-level/all-packages.nix
index 5f3300b6df9..e333d5a7094 100644
--- i/pkgs/top-level/all-packages.nix
+++ w/pkgs/top-level/all-packages.nix
@@ -9039,7 +9039,9 @@ with pkgs;
 
   silc_server = callPackage ../servers/silc-server { };
 
-  sile = callPackage ../tools/typesetting/sile { };
+  sile = callPackage ../tools/typesetting/sile {
+    lua = lua5_4;
+  };
 
   silver-searcher = callPackage ../tools/text/silver-searcher { };
 
```

Which will keep the expression's `lua` argument the same. Since building `sile` is not that time consuming, I'd pick a default Lua you wish to use and go with that.
