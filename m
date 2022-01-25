From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc: add section about new lines in mkDerivation
Date: Tue, 25 Jan 2022 14:28:24 +0000
Message-ID: <156713.patch.99b6049047dc@nixpkgs.nixlore.dev>
In-Reply-To: <156713@nixpkgs.nixlore.dev>
References: <156713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156713/commits/99b6049047dc875ea19383b6c71ce4e0a6ccd925
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../coding-conventions.chapter.md             | 49 +++++++++++++++++++
 1 file changed, 49 insertions(+)

diff --git a/doc/contributing/coding-conventions.chapter.md b/doc/contributing/coding-conventions.chapter.md
index 79d90c23a40f..0f44e1f0a8c1 100644
--- a/doc/contributing/coding-conventions.chapter.md
+++ b/doc/contributing/coding-conventions.chapter.md
@@ -169,6 +169,55 @@
   })
   ```
 
+- Between first level not string-like variables in `mkDerivation` like `buildInputs`, `patches` or `meta` should be an empty line to make the code less cramped and more clear:
+
+  ```nix
+  { stdenv, pkg-config, libxml2 }:
+
+  stdenv.mkDerivation {
+    pname = "nix";
+    version = "2.5.0";
+
+    src = ./.;
+
+    patches = [
+      (fetchpatch {
+        url = "...";
+        sha256 = "...";
+      })
+    ];
+
+    nativeBuildInputs = [ pkg-config ];
+
+    buildInputs = [ libxml2 ];
+
+    meta = with lib; {
+      homepage = "https://nixos.org";
+    };
+  };
+  ```
+
+  instead of
+
+  ```nix
+  { stdenv, pkg-config, libxml2 }:
+  stdenv.mkDerivation {
+    pname = "nix";
+    version = "2.5.0";
+    src = ./.;
+    patches = [
+      (fetchpatch {
+        url = "...";
+        sha256 = "...";
+      })
+    ];
+    nativeBuildInputs = [ pkg-config ];
+    buildInputs = [ libxml2 ];
+    meta = with lib; {
+      homepage = "https://nixos.org";
+    };
+  };
+
 - Unnecessary string conversions should be avoided. Do
 
   ```nix
