From: "Milan Hauth" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] radare2.withPlugins: init
Date: Sun, 29 Jan 2023 15:38:22 +0000
Message-ID: <213388.patch.f555453848e9@nixpkgs.nixlore.dev>
In-Reply-To: <213388@nixpkgs.nixlore.dev>
References: <213388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213388/commits/f555453848e91d770dbbe81bf7151cb1809e18e7
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/analysis/radare2/default.nix        | 27 +++++++++++++++++++
 1 file changed, 27 insertions(+)

diff --git a/pkgs/development/tools/analysis/radare2/default.nix b/pkgs/development/tools/analysis/radare2/default.nix
index 905e78fd7655..824d04dbbfab 100644
--- a/pkgs/development/tools/analysis/radare2/default.nix
+++ b/pkgs/development/tools/analysis/radare2/default.nix
@@ -1,4 +1,8 @@
 { lib
+, callPackage
+, symlinkJoin
+, pkgs
+, makeWrapper
 , stdenv
 , fetchFromGitHub
 , buildPackages
@@ -116,4 +120,27 @@ stdenv.mkDerivation rec {
     maintainers = with maintainers; [ raskin makefu mic92 arkivm ];
     platforms = platforms.unix;
   };
+
+  # TODO better?
+  passthru = {
+    plugins = {
+    };
+    # nix-build -E "with import ./. {}; pkgs.radare2.withPlugins [\"r2ghidra\"]"
+    # TODO better?
+    # load plugins from multiple paths https://github.com/radareorg/radare2/issues/21300
+    withPlugins = pluginNames: symlinkJoin {
+      name = "radare2-with-plugins";
+      paths = [ pkgs.radare2 ] ++ (map (name: pkgs.radare2.plugins.${name}) pluginNames);
+      # TODO future: use ABI-compatible plugin-dir 5.7.x https://github.com/radareorg/radare2/pull/20545
+      buildInputs = [
+        makeWrapper
+      ];
+      postBuild = ''
+        (set -x
+        wrapProgram $out/bin/r2 \
+          --set R2_LIBR_PLUGINS $out/lib/radare2/${pkgs.radare2.version}
+        )
+      '';
+    };
+  };
 }
