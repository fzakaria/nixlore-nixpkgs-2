From: "Luke Gorrie" <luke@nuddy.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lisp-modules.mgl-pax: include bundled systems
Date: Fri, 05 May 2023 08:11:05 +0000
Message-ID: <230059.patch.9ba325330edb@nixpkgs.nixlore.dev>
In-Reply-To: <230059@nixpkgs.nixlore.dev>
References: <230059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230059/commits/9ba325330edbba4826bdcd958d53dd8524b90b8e
X-GitHub-Login: lukego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Include the MGL-PAX systems for generating and maintaining
documentation. Add the necessary dependencies of these.

This makes the MGL-PAX package more heavy-weight. Maybe it would be
better to split MGL-PAX up into separate Nix packages in the future.
That might also make it possible to include the test cases without
creating a circular dependency.
---
 pkgs/development/lisp-modules/ql.nix | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/lisp-modules/ql.nix b/pkgs/development/lisp-modules/ql.nix
index 71043571275d..2ece14cdaba2 100644
--- a/pkgs/development/lisp-modules/ql.nix
+++ b/pkgs/development/lisp-modules/ql.nix
@@ -223,7 +223,21 @@ let
       lispLibs = o.lispLibs ++ [
         self.mcclim
       ];
-});
+    });
+    mgl-pax = super.mgl-pax.overrideLispAttrs (o: {
+      systems = [ "mgl-pax"
+                  "mgl-pax/navigate" "mgl-pax/document" "mgl-pax/transcribe"
+                  "mgl-pax/full"
+                  # "mgl-pax/test" "mgl-pax/test-extension"
+                ];
+      lispLibs = o.lispLibs ++ (with self; [
+        # Manually scraped from mgl-pax.asd systems.
+        alexandria _3bmd _3bmd-ext-code-blocks colorize md5 swank
+        # excludes 'try' test library that would make a circular dependency:
+        #   mgl-pax -> try -> mgl-pax
+      ]);
+
+    });
   });
 
   qlpkgs =
