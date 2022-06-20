From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/41] accomodate glib
Date: Mon, 20 Jun 2022 12:25:47 +0000
Message-ID: <178320.patch.1f37ef1893c1@nixpkgs.nixlore.dev>
In-Reply-To: <178320@nixpkgs.nixlore.dev>
References: <178320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178320/commits/1f37ef1893c1aed3a18bc2f7323c001c58fa2618
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/koreader/default.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/applications/misc/koreader/default.nix b/pkgs/applications/misc/koreader/default.nix
index 566592f88bd0..9bd4ffecb027 100644
--- a/pkgs/applications/misc/koreader/default.nix
+++ b/pkgs/applications/misc/koreader/default.nix
@@ -16,6 +16,7 @@
 , perl
 , which
 , python27
+, python3
 , glib
 , gnutar
 , gtk3-x11
@@ -88,6 +89,17 @@ in stdenv.mkDerivation {
     substituteInPlace \
       base/thirdparty/harfbuzz/CMakeLists.txt \
       --replace BINARY_DIR}/lib BINARY_DIR}/lib/
+
+    for A in \
+      base/thirdparty/glib/build/git_checkout/glib/gobject/glib-mkenums.in \
+      base/thirdparty/glib/build/git_checkout/glib/glib/gtester-report.in \
+      base/thirdparty/glib/build/git_checkout/glib/gobject/tests/taptestrunner.py \
+      base/thirdparty/glib/build/git_checkout/glib/gio/gio-querymodules-wrapper.py \
+      base/thirdparty/glib/build/git_checkout/glib/gio/tests/gengiotypefuncs.py \
+      base/thirdparty/glib/build/git_checkout/glib/gio/gdbus-2.0/codegen/gdbus-codegen.in \
+      base/thirdparty/glib/build/git_checkout/glib/gobject/glib-mkenums.in \
+      base/thirdparty/glib/build/git_checkout/glib/gobject/glib-genmarshal.in \
+      ; do substituteInPlace $A --replace /usr/bin/env ${coreutils}/bin/env; done
     '';
 
   patches = [
@@ -157,6 +169,7 @@ in stdenv.mkDerivation {
     coreutils
     luarocks
     python27
+    python3
   ];
 
   buildInputs = [
