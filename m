From: "cwyc" <16950437+cwyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] cleaned up setuphook test will squash before merge
Date: Sun, 02 Jan 2022 23:13:19 +0000
Message-ID: <153275.patch.86b36ddedfac@nixpkgs.nixlore.dev>
In-Reply-To: <153275@nixpkgs.nixlore.dev>
References: <153275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153275/commits/86b36ddedfacd964f4606313ead2e4931d6e87b2
X-GitHub-Login: cwyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../setup-hooks/wrap-gapps-hook/default.nix       | 15 +--------------
 .../wrap-gapps-hook/tests/sample-module.nix       | 13 +++++++++++++
 2 files changed, 14 insertions(+), 14 deletions(-)
 create mode 100644 pkgs/build-support/setup-hooks/wrap-gapps-hook/tests/sample-module.nix

diff --git a/pkgs/build-support/setup-hooks/wrap-gapps-hook/default.nix b/pkgs/build-support/setup-hooks/wrap-gapps-hook/default.nix
index 274e8f080673..2879b18830ea 100644
--- a/pkgs/build-support/setup-hooks/wrap-gapps-hook/default.nix
+++ b/pkgs/build-support/setup-hooks/wrap-gapps-hook/default.nix
@@ -43,6 +43,7 @@ makeSetupHook {
 
     passthru.tests = let
       sample-project = ./tests/sample-project;
+      mock-pixbuf-module = callPackage ./tests/sample-module.nix {};
 
       testLib = callPackage ./tests/lib.nix { };
       inherit (testLib) expectSomeLineContainingYInFileXToMentionZ;
@@ -68,20 +69,6 @@ makeSetupHook {
         ''
       );
 
-      # Stopgap as no modules have been packaged yet
-      mock-pixbuf-module = stdenv.mkDerivation {
-        name = "mock-gdk-pixbuf-module";
-        outputs = ["out" "lib"];
-        dontUnpack = true;
-        buildPhase = ''
-          mkdir -p $out
-          mkdir -p $lib/$(dirname ${gdk-pixbuf.cacheFile})
-          touch $lib/${gdk-pixbuf.cacheFile}
-        '';
-        dontInstall = true;
-        dontFixup = true;
-      };
-
       pixbuf-modules = basic.overrideAttrs (old: {extraGdkPixbufModules = [mock-pixbuf-module];});
 
       pixbuf-modules-check = let
diff --git a/pkgs/build-support/setup-hooks/wrap-gapps-hook/tests/sample-module.nix b/pkgs/build-support/setup-hooks/wrap-gapps-hook/tests/sample-module.nix
new file mode 100644
index 000000000000..09bff039c3ad
--- /dev/null
+++ b/pkgs/build-support/setup-hooks/wrap-gapps-hook/tests/sample-module.nix
@@ -0,0 +1,13 @@
+{stdenv, gdk-pixbuf}:
+stdenv.mkDerivation {
+  name = "mock-gdk-pixbuf-module";
+  outputs = ["out" "bin"];
+  dontUnpack = true;
+  buildPhase = ''
+    mkdir -p $bin
+    mkdir -p $out/$(dirname ${gdk-pixbuf.cacheFile})
+    touch $out/${gdk-pixbuf.cacheFile}
+  '';
+  dontInstall = true;
+  dontFixup = true;
+}
\ No newline at end of file
