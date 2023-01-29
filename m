From: "Milan Hauth" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] iaito.withPlugins: init
Date: Sun, 29 Jan 2023 15:38:24 +0000
Message-ID: <213388.patch.f2113a4fa18a@nixpkgs.nixlore.dev>
In-Reply-To: <213388@nixpkgs.nixlore.dev>
References: <213388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213388/commits/f2113a4fa18ae3e4f857a1ad50dbde28cc7dbb96
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/iaito/default.nix | 26 ++++++++++++++++++++++++++
 1 file changed, 26 insertions(+)

diff --git a/pkgs/tools/security/iaito/default.nix b/pkgs/tools/security/iaito/default.nix
index b3b1b805c5d9..c7c4c6b7cf74 100644
--- a/pkgs/tools/security/iaito/default.nix
+++ b/pkgs/tools/security/iaito/default.nix
@@ -1,4 +1,5 @@
 { lib
+, pkgs
 , stdenv
 , fetchFromGitHub
 , meson
@@ -9,6 +10,8 @@
 , qttools
 , radare2
 , wrapQtAppsHook
+, symlinkJoin
+, makeWrapper
 , nix-update-script
 }:
 
@@ -67,4 +70,27 @@ stdenv.mkDerivation rec {
     maintainers = with maintainers; [ azahi ];
     platforms = platforms.linux;
   };
+
+  # TODO better?
+  # based on pkgs/development/tools/analysis/radare2/default.nix
+  passthru = {
+    plugins = radare2.plugins;
+    # nix-shell -E 'with import ./. {}; mkShell { buildInputs = [ (iaito.withPlugins ["r2ghidra"]) ]; }'
+    # TODO better?
+    # load plugins from multiple paths https://github.com/radareorg/radare2/issues/21300
+    withPlugins = pluginNames: symlinkJoin {
+      name = "iaito-with-plugins";
+      paths = [ pkgs.iaito radare2 ] ++ (map (name: radare2.plugins.${name}) pluginNames);
+      # TODO future: use ABI-compatible plugin-dir 5.7.x https://github.com/radareorg/radare2/pull/20545
+      buildInputs = [
+        makeWrapper
+      ];
+      postBuild = ''
+        (set -x
+        wrapProgram $out/bin/iaito \
+          --set R2_LIBR_PLUGINS $out/lib/radare2/${radare2.version}
+        )
+      '';
+    };
+  };
 }
