From: "Piper McCorkle" <contact@piperswe.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/27] release: attempt to fix eval
Date: Wed, 13 Oct 2021 03:38:57 +0000
Message-ID: <141448.patch.b5d08be0e004@nixpkgs.nixlore.dev>
In-Reply-To: <141448@nixpkgs.nixlore.dev>
References: <141448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141448/commits/b5d08be0e00452b314ad32bacbf5e571063cf39b
X-GitHub-Login: piperswe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/release.nix | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/top-level/release.nix b/pkgs/top-level/release.nix
index 0381695400ec..94e55fce22aa 100644
--- a/pkgs/top-level/release.nix
+++ b/pkgs/top-level/release.nix
@@ -164,15 +164,15 @@ let
         };
 
       stdenvBootstrapTools = with lib;
-        genAttrs systemsWithAnySupport
-          (system: {
-            inherit
-              (import ../stdenv/linux/scratch {
-                from = "x86_64-linux";
-                to = system;
-              })
-              dist test;
-          })
+        genAttrs supportedSystems
+          (from: genAttrs systemsWithAnySupport
+            (to: {
+              inherit
+                (import ../stdenv/linux/scratch {
+                  inherit from to;
+                })
+                dist test;
+            }))
         # darwin is special in this
         // optionalAttrs supportDarwin {
           x86_64-darwin =
