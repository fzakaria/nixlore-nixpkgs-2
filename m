From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] buildLuarocksPackage: add bashNonInteractive for program shebangs
Date: Sun, 13 Dec 2026 20:29:25 +0000
Message-ID: <602004.patch.d8c8e1b423ca@nixpkgs.nixlore.dev>
In-Reply-To: <602004@nixpkgs.nixlore.dev>
References: <602004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602004/commits/d8c8e1b423ca3768f7e3febd22242f9452c39def
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interpreters/lua-5/build-luarocks-package.nix    | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/lua-5/build-luarocks-package.nix b/pkgs/development/interpreters/lua-5/build-luarocks-package.nix
index 8209abaeced0..4acd96f8f08d 100644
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
@@ -123,7 +124,12 @@ let
             # example externalDeps': [ { name = "CRYPTO"; dep = pkgs.openssl; } ]
             externalDeps' = lib.filter (dep: !lib.isDerivation dep) self.externalDeps;
           in
-          [ luarocks_bootstrap ] ++ buildInputs ++ (map (d: d.dep) externalDeps');
+          [ luarocks_bootstrap ]
+          # luarocks writes a "#!/bin/sh" launcher for every program of a rock,
+          # and patchShebangs can only resolve it with a shell in the host inputs.
+          ++ lib.optional (lib.meta.availableOn stdenv.hostPlatform bashNonInteractive) bashNonInteractive
+          ++ buildInputs
+          ++ (map (d: d.dep) externalDeps');
 
         # propagate lua to active setup-hook in nix-shell
         propagatedBuildInputs = propagatedBuildInputs ++ [ lua ];
@@ -146,7 +152,9 @@ let
         # TODO make it the default variable
         luarocksConfig =
           let
-            externalDepsGenerated = lib.filter (drv: !drv ? luaModule) (
+            # bashNonInteractive is a host input for the shebangs only; keep it
+            # out of the luarocks external dependency search path.
+            externalDepsGenerated = lib.filter (drv: !drv ? luaModule && drv != bashNonInteractive) (
               self.finalPackage.nativeBuildInputs ++ self.propagatedBuildInputs ++ self.buildInputs
             );
 
