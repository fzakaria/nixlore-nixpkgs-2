From: "Vonfry" <mail@vonfry.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] librime: add custom RIME_PLUGINS_DIR
Date: Sat, 18 Dec 2021 04:03:57 +0000
Message-ID: <151155.patch.0620deceb032@nixpkgs.nixlore.dev>
In-Reply-To: <151155@nixpkgs.nixlore.dev>
References: <151155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151155/commits/0620deceb032170062585f2833784167e573f870
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are two way to add plugins. One is put sources into RIME_SRC_DIR/pluigns
which will cause mass rebuilding for referrers if new plugins are added.
The other is set this one and loads shared libraries at runtime.

RIME_PLUGINS_DIR is passed by cmake so it cannot be changed at runtime.
---
 .../development/libraries/librime/default.nix | 16 ++++++++-
 .../libraries/librime/rime-plugin-dir.patch   | 34 +++++++++++++++++++
 2 files changed, 49 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/libraries/librime/rime-plugin-dir.patch

diff --git a/pkgs/development/libraries/librime/default.nix b/pkgs/development/libraries/librime/default.nix
index 3a2ca1e18c15..ea30e05cb81f 100644
--- a/pkgs/development/libraries/librime/default.nix
+++ b/pkgs/development/libraries/librime/default.nix
@@ -1,5 +1,6 @@
 { lib, stdenv, fetchFromGitHub, cmake, boost, glog, leveldb, marisa, opencc,
-  libyamlcpp, gtest, capnproto, pkg-config }:
+  libyamlcpp, gtest, capnproto, pkg-config, withExternalPlugins ? true,
+  withPrivateHeaders ?  withExternalPlugins }:
 
 stdenv.mkDerivation rec {
   pname = "librime";
@@ -16,6 +17,19 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ boost glog leveldb marisa opencc libyamlcpp gtest capnproto ];
 
+  cmakeFlags = with lib;
+    optionals withExternalPlugins [ "-DENABLE_EXTERNAL_PLUGINS=ON"
+                                    "-DRIME_PLUGINS_DIR=share/librime/plugins"
+                                  ] ++
+    optional withPrivateHeaders "-DINSTALL_PRIVATE_HEADERS=ON";
+
+  patches = [ ./rime-plugin-dir.patch ];
+
+  postInstall = lib.optionalString withPrivateHeaders ''
+    # Some plugins need these headers.
+    cp -r ../thirdparty/include/* $out/include
+    '';
+
   meta = with lib; {
     homepage    = "https://rime.im/";
     description = "Rime Input Method Engine, the core library";
diff --git a/pkgs/development/libraries/librime/rime-plugin-dir.patch b/pkgs/development/libraries/librime/rime-plugin-dir.patch
new file mode 100644
index 000000000000..6c192c39314d
--- /dev/null
+++ b/pkgs/development/libraries/librime/rime-plugin-dir.patch
@@ -0,0 +1,34 @@
+diff --git a/plugins/plugins_module.cc b/plugins/plugins_module.cc
+index 7a567be..2dd776c 100644
+--- a/plugins/plugins_module.cc
++++ b/plugins/plugins_module.cc
+@@ -13,6 +13,10 @@
+ #include <rime/registry.h>
+ #include <rime_api.h>
+ 
++#include <cstdlib>
++#include <cstdio>
++#include <unistd.h>
++
+ namespace fs = boost::filesystem;
+ 
+ namespace rime {
+@@ -95,7 +99,17 @@ PluginManager& PluginManager::instance() {
+ }  // namespace rime
+ 
+ static void rime_plugins_initialize() {
+-  rime::PluginManager::instance().LoadPlugins(RIME_PLUGINS_DIR);
++  char *plugin_dir_env = getenv("RIME_PLUGINS_DIR");
++  char plugins_dir[256];
++  if (plugin_dir_env == NULL) {
++    snprintf(plugins_dir, sizeof(plugins_dir),
++        "%s/%s/%s",
++        "/etc/profiles/per-user", getlogin(), RIME_PLUGINS_DIR
++        );
++  } else {
++    snprintf(plugins_dir, sizeof(plugins_dir), "%s", plugin_dir_env);
++  }
++  rime::PluginManager::instance().LoadPlugins(plugins_dir);
+ }
+ 
+ static void rime_plugins_finalize() {}
