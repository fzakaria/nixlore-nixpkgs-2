From: "SCOTT-HAMILTON" <sgn.hamilton+github@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/37] cairo: fix static build
Date: Sun, 29 Aug 2021 17:59:52 +0000
Message-ID: <136107.patch.4d617bf3b567@nixpkgs.nixlore.dev>
In-Reply-To: <136107@nixpkgs.nixlore.dev>
References: <136107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136107/commits/4d617bf3b56763f8d72816c1a4cb9a09f2454eef
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/static.nix | 28 ++++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)

diff --git a/pkgs/top-level/static.nix b/pkgs/top-level/static.nix
index de2ce7b17032..b920680496ce 100644
--- a/pkgs/top-level/static.nix
+++ b/pkgs/top-level/static.nix
@@ -132,6 +132,34 @@ in rec {
     in " ${super.lib.concatStringsSep " " libs}";
   });
 
+  cairo = super.cairo.overrideAttrs (old: {
+    postPatch = (old.postPatch or "") + ''
+      substituteInPlace config.h.in \
+        --replace '#undef HAVE_XRENDERCREATECONICALGRADIENT' \
+                  '#define HAVE_XRENDERCREATECONICALGRADIENT 1' \
+        --replace '#undef HAVE_XRENDERCREATERADIALGRADIENT' \
+                  '#define HAVE_XRENDERCREATERADIALGRADIENT 1' \
+        --replace '#undef HAVE_XRENDERCREATELINEARGRADIENT' \
+                  '#define HAVE_XRENDERCREATELINEARGRADIENT 1'
+      rm -rf test
+      substituteInPlace configure \
+        --replace 'test/Makefile' "" \
+        --replace 'test/pdiff/Makefile' ""
+    '';
+    postConfigure = ''
+      substituteInPlace Makefile \
+        --replace 'am__append_1 = boilerplate test perf' \
+                  'am__append_1 = boilerplate' \
+        --replace 'DIST_SUBDIRS = src doc util boilerplate test perf' \
+                  'DIST_SUBDIRS = src doc util boilerplate'
+    '';
+    buildInputs = (old.buildInputs or []) ++ [ super.libglvnd ];
+    configureFlags = (old.configureFlags or []) ++ [
+      "--disable-glx"
+    ];
+    NIX_LDFLAGS = " -lGLdispatch";
+  });
+
   curl = super.curl.override {
     # brotli doesn't build static (Mar. 2021)
     brotliSupport = false;
