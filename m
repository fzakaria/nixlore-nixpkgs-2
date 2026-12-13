From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] buildLuarocksPackage: add bashNonInteractive for program shebangs
Date: Sun, 13 Dec 2026 20:29:25 +0000
Message-ID: <602004.patch.dfeafcbe08d9@nixpkgs.nixlore.dev>
In-Reply-To: <602004@nixpkgs.nixlore.dev>
References: <602004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602004/commits/dfeafcbe08d991c5147d00bab153d17915da4c6c
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interpreters/lua-5/build-luarocks-package.nix  | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/lua-5/build-luarocks-package.nix b/pkgs/development/interpreters/lua-5/build-luarocks-package.nix
index 8209abaeced0..233cefdb6b17 100644
--- a/pkgs/development/interpreters/lua-5/build-luarocks-package.nix
+++ b/pkgs/development/interpreters/lua-5/build-luarocks-package.nix
@@ -2,6 +2,7 @@
 {
   lib,
   stdenv,
+  bashNonInteractive,
   lua,
   wrapLua,
   luarocks_bootstrap,
@@ -123,7 +124,14 @@ let
             # example externalDeps': [ { name = "CRYPTO"; dep = pkgs.openssl; } ]
             externalDeps' = lib.filter (dep: !lib.isDerivation dep) self.externalDeps;
           in
-          [ luarocks_bootstrap ] ++ buildInputs ++ (map (d: d.dep) externalDeps');
+          [ luarocks_bootstrap ]
+          # luarocks writes a "#!/bin/sh" launcher for every program of a rock,
+          # and patchShebangs can only resolve it with a shell in the host inputs.
+          ++ lib.optionals (lib.meta.availableOn stdenv.hostPlatform bashNonInteractive) [
+            bashNonInteractive
+          ]
+          ++ buildInputs
+          ++ (map (d: d.dep) externalDeps');
 
         # propagate lua to active setup-hook in nix-shell
         propagatedBuildInputs = propagatedBuildInputs ++ [ lua ];
@@ -146,7 +154,9 @@ let
         # TODO make it the default variable
         luarocksConfig =
           let
-            externalDepsGenerated = lib.filter (drv: !drv ? luaModule) (
+            # bashNonInteractive is a host input for the shebangs only; keep it
+            # out of the luarocks external dependency search path.
+            externalDepsGenerated = lib.filter (drv: !drv ? luaModule && drv != bashNonInteractive) (
               self.finalPackage.nativeBuildInputs ++ self.propagatedBuildInputs ++ self.buildInputs
             );
 
