From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc/lua: describe what lua and luaPackages refer to
Date: Sun, 13 Dec 2026 15:55:42 +0000
Message-ID: <601906.patch.f97354e732a1@nixpkgs.nixlore.dev>
In-Reply-To: <601906@nixpkgs.nixlore.dev>
References: <601906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601906/commits/f97354e732a185a7559996071b4db437b85dfada
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The manual said `lua` and `lua5` point at `lua5_5`, and that
`lua.withPackages` passes `luaPackages`. Since the aliases were added,
`lua` and `lua5` have referred to `lua5_5_compat`, while `luaPackages`
refers to `lua55Packages`, which is built against `lua5_5`.

That makes `lua.pkgs` a separate package set from `luaPackages`. Hydra
does not build it, so its libraries usually come from source, and
mixing libraries from the two sets in one environment fails on
conflicting `bin/lua` paths. Document both.

The withPackages example now uses lua5_5 instead of the lua alias,
which is not meant for use inside nixpkgs.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 doc/languages-frameworks/lua.section.md | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/doc/languages-frameworks/lua.section.md b/doc/languages-frameworks/lua.section.md
index d2dd289ac484..6edef75a14d3 100644
--- a/doc/languages-frameworks/lua.section.md
+++ b/doc/languages-frameworks/lua.section.md
@@ -17,8 +17,12 @@ The main package set contains attributes for these package sets, e.g.
 `lua52Packages` refers to `lua5_2.pkgs` and `lua55Packages` to
 `lua5_5.pkgs`.
 
-`lua`, `lua5` and `luaPackages` are convenience aliases for use outside of
-nixpkgs and are currently assigned to `lua5_5` and `lua55Packages`.
+`lua`, `lua5` and `luaPackages` are convenience aliases for use outside of nixpkgs.
+`lua` and `lua5` refer to `lua5_5_compat`, a Lua 5.5 build that keeps deprecated functions such as `math.pow`.
+`luaPackages` refers to `lua55Packages`, whose libraries are built against `lua5_5`.
+Because the interpreter builds differ, `lua.pkgs` and `luaPackages` are separate package sets.
+Hydra builds `lua55Packages` but not `lua5_5_compat.pkgs`, so libraries from `lua.pkgs` are usually built from source instead of downloaded from the binary cache.
+Libraries from the two sets cannot be combined in one environment: each brings its own interpreter, so the environment fails to build with two conflicting `bin/lua` paths.
 
 Note that nixpkgs patches the non-luajit interpreters to avoid referring to
 `/usr` and have `;;` (a [placeholder](https://www.lua.org/manual/5.1/manual.html#pdf-package.path) replaced with the default LUA_PATH) work correctly.
@@ -284,11 +288,12 @@ The `lua.withPackages` takes a function as an argument that is passed the set of
 Using the `withPackages` function, the previous example for the luafilesystem environment can be written like this:
 
 ```nix
-lua.withPackages (ps: [ ps.luafilesystem ])
+lua5_5.withPackages (ps: [ ps.luafilesystem ])
 ```
 
-`withPackages` passes the correct package set for the specific interpreter version as an argument to the function. In the above example, `ps` equals `luaPackages`.
-But you can also easily switch to using `lua5_1`:
+`withPackages` passes the correct package set for the specific interpreter version as an argument to the function.
+In the above example, `ps` equals `lua5_5.pkgs`, which is `lua55Packages`.
+To use another interpreter version, such as `lua5_1`, call its `withPackages` instead:
 
 ```nix
 lua5_1.withPackages (ps: [ ps.lua ])
