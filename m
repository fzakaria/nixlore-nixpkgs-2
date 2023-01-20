From: "Silvan Mosberger" <silvan.mosberger@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] documentation-highlighter: Only depend on needed files
Date: Fri, 20 Jan 2023 21:44:44 +0000
Message-ID: <211832.patch.f6e5ea8a2c08@nixpkgs.nixlore.dev>
In-Reply-To: <211832@nixpkgs.nixlore.dev>
References: <211832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211832/commits/f6e5ea8a2c0872acd83b98dd37e32f28006407b7
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Makes the build independency of the default.nix and update.sh file by
explicitly specifying the files that are needed in the result

This allows changing those files without causing a rebuild
---
 pkgs/misc/documentation-highlighter/default.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/misc/documentation-highlighter/default.nix b/pkgs/misc/documentation-highlighter/default.nix
index 2a34e36742d5..22ea3a5f86e3 100644
--- a/pkgs/misc/documentation-highlighter/default.nix
+++ b/pkgs/misc/documentation-highlighter/default.nix
@@ -7,6 +7,16 @@ runCommand "documentation-highlighter" {
     platforms = lib.platforms.all;
     maintainers = [ lib.maintainers.grahamc ];
   };
+  src = lib.sources.cleanSourceWith {
+    src = ./.;
+    filter = path: type: lib.elem path (map toString [
+      ./highlight.pack.js
+      ./LICENSE
+      ./loader.js
+      ./mono-blue.css
+      ./README.md
+    ]);
+  };
 } ''
-  cp -r ${./.} $out
+  cp -r "$src" "$out"
 ''
