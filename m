From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lua: fix on darwin by using makeBinaryWrapper
Date: Fri, 13 May 2022 09:07:23 +0000
Message-ID: <172749.c1125824908@nixpkgs.nixlore.dev>
In-Reply-To: <172749@nixpkgs.nixlore.dev>
References: <172749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172749#issuecomment-1125824908
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quoting from #172341 :

> I think it was marked as broken on Darwin due to wrapper issues (#171473), but it shouldn't be in general. I don't know what that is about.

@alerque I see now that `lua5.4-zlib` was broken and that's what caused sile to be marked as broken by `nixpkgs-review`.

As for the `compat53` issue, perhaps @alerque you'd wish to open a new PR with this diff:

```diff
diff --git c/pkgs/tools/typesetting/sile/default.nix i/pkgs/tools/typesetting/sile/default.nix
index 4bff8ab3ae3..5e83cdd766f 100644
--- c/pkgs/tools/typesetting/sile/default.nix
+++ i/pkgs/tools/typesetting/sile/default.nix
@@ -18,7 +18,6 @@ let
   luaEnv = lua.withPackages(ps: with ps; [
     cassowary
     cosmo
-    compat53
     linenoise
     lpeg
     lua-zlib
@@ -33,6 +32,8 @@ let
     penlight
     stdlib
     vstruct
+  ] ++ lib.optionals (lib.versionOlder lua.luaversion "5.3") [
+    compat53
   ]);
 in

```
