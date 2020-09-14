From: "ryneeverett" <ryneeverett@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] chromium-extensions: patch in consistent id's
Date: Mon, 14 Sep 2020 22:51:14 +0000
Message-ID: <98014.patch.2cb61c2d02a9@nixpkgs.nixlore.dev>
In-Reply-To: <98014@nixpkgs.nixlore.dev>
References: <98014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98014/commits/2cb61c2d02a9a6a9e4548b32cd35f0eab3e45adc
X-GitHub-Login: ryneeverett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Extension id's are generated from a hash of the extension path. In
development this is fine as the extension is updated in place, but as a
nix package this would cause state to be lost on every rebuild when the
path changes.  Therefore we replace the path with the extension's name
for the purposes of generating an id.
---
 .../networking/browsers/chromium/common.nix   |  1 +
 ...extension-id-for-packaged-extensions.patch | 48 +++++++++++++++++++
 .../networking/browsers/chromium/plugins.nix  | 17 +++++--
 .../browsers/ungoogled-chromium/common.nix    |  1 +
 ...extension-id-for-packaged-extensions.patch | 48 +++++++++++++++++++
 .../browsers/ungoogled-chromium/plugins.nix   | 17 +++++--
 6 files changed, 124 insertions(+), 8 deletions(-)
 create mode 100644 pkgs/applications/networking/browsers/chromium/patches/consistent-extension-id-for-packaged-extensions.patch
 create mode 100644 pkgs/applications/networking/browsers/ungoogled-chromium/patches/consistent-extension-id-for-packaged-extensions.patch

diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix
index 7de238dae8ef..e391844b72c5 100644
--- a/pkgs/applications/networking/browsers/chromium/common.nix
+++ b/pkgs/applications/networking/browsers/chromium/common.nix
@@ -157,6 +157,7 @@ let
       ./patches/remove-webp-include-69.patch
       ./patches/no-build-timestamps.patch
       ./patches/widevine-79.patch
+      ./patches/consistent-extension-id-for-packaged-extensions.patch
       # Unfortunately, chromium regularly breaks on major updates and
       # then needs various patches backported in order to be compiled with GCC.
       # Good sources for such patches and other hints:
diff --git a/pkgs/applications/networking/browsers/chromium/patches/consistent-extension-id-for-packaged-extensions.patch b/pkgs/applications/networking/browsers/chromium/patches/consistent-extension-id-for-packaged-extensions.patch
new file mode 100644
index 000000000000..7c4c9c8a5cec
--- /dev/null
+++ b/pkgs/applications/networking/browsers/chromium/patches/consistent-extension-id-for-packaged-extensions.patch
@@ -0,0 +1,48 @@
+From 08188f4303c279861121e85d8d3a6402e6208683 Mon Sep 17 00:00:00 2001
+From: ryneeverett <ryneeverett@gmail.com>
+Date: Sat, 26 Sep 2020 14:04:43 +0000
+Subject: [PATCH] Consistent extension id's for packaged extensions
+
+Extension id's are generated from a hash of the extension path. In
+development this is fine as the extension is updated in place, but as a
+nix package this would cause state to be lost on every rebuild when the
+path changes.  Therefore we replace the path with the extension's name
+for the purposes of generating an id.
+---
+ components/crx_file/id_util.cc | 13 +++++++++++++
+ 1 file changed, 13 insertions(+)
+
+diff --git a/components/crx_file/id_util.cc b/components/crx_file/id_util.cc
+index a6250c1f60e6..c624b4162e94 100644
+--- a/components/crx_file/id_util.cc
++++ b/components/crx_file/id_util.cc
+@@ -8,6 +8,7 @@
+ 
+ #include "base/files/file_path.h"
+ #include "base/hash/sha1.h"
++#include "base/json/json_reader.h"
+ #include "base/strings/string_number_conversions.h"
+ #include "base/strings/string_util.h"
+ #include "build/build_config.h"
+@@ -62,6 +63,18 @@ std::string GenerateIdForPath(const base::FilePath& path) {
+   const base::StringPiece path_bytes(
+       reinterpret_cast<const char*>(new_path.value().data()),
+       new_path.value().size() * sizeof(base::FilePath::CharType));
++
++  const char* nix_map_chars = getenv("NIX_CHROMIUM_EXTENSION_MAP");
++  if (nix_map_chars) {
++    std::string nix_map_str(nix_map_chars);
++    const auto nix_map_json = base::JSONReader::Read(nix_map_str);
++    const auto* nix_store_mapped = nix_map_json->FindKey(path_bytes);
++    if (nix_store_mapped) {
++      std::string extension_name_str(nix_store_mapped->GetString());
++      return GenerateId(extension_name_str);
++    }
++  }
++
+   return GenerateId(path_bytes);
+ }
+ 
+-- 
+2.25.4
+
diff --git a/pkgs/applications/networking/browsers/chromium/plugins.nix b/pkgs/applications/networking/browsers/chromium/plugins.nix
index 1eb29b4db101..0c6d7addd1b3 100644
--- a/pkgs/applications/networking/browsers/chromium/plugins.nix
+++ b/pkgs/applications/networking/browsers/chromium/plugins.nix
@@ -35,7 +35,7 @@ let
     shEsc = val: "'${replaceStrings ["'"] ["'\\''"] val}'";
     mkSh = val: "'${replaceStrings shSearch shReplace (shEsc val)}'";
     mkFlag = flag: ["--add-flags" (shEsc flag)];
-    mkEnvVar = key: val: ["--set" (shEsc key) (shEsc val)];
+    mkEnvVar = key: val: ["--set" (shEsc key) val];
     envList = mapAttrsToList mkEnvVar envVars;
     quoted = map mkSh (flatten ((map mkFlag flags) ++ envList));
   in ''
@@ -90,16 +90,25 @@ let
   extensions = stdenv.mkDerivation {
     name = "chromium-extensions";
     builder = let
-      extpaths = concatStringsSep "," enableExtensions;
+      extensionLoadPaths = strings.concatStringsSep "," enableExtensions;
+
+      extensionPaths = map (ext: builtins.unsafeDiscardStringContext (toString ext)) enableExtensions;
+      stripHash = storePath: strings.concatStringsSep "-" (lists.drop 1 (lists.flatten (builtins.split "-" (lists.last (builtins.split "/" storePath)))));
+      getExtensionName = storePath: lists.last (builtins.split "^chromium-extensions-" (builtins.parseDrvName (stripHash storePath)).name);
+      extMap = builtins.toJSON (listToAttrs (map (extPath: { name = toString extPath; value = getExtensionName extPath; }) extensionPaths));
     in pkgs.writeScript "builder.sh" ''
       source $stdenv/setup
 
-      extpaths=${extpaths}
+      extpaths="${extensionLoadPaths}"
+      extmap='${extMap}'
       ${mkPluginInfo {
-        allowedVars = [ "extpaths"];
+        allowedVars = [ "extpaths" "extmap" ];
         flags = [
           "--load-extension=@extpaths@"
         ];
+        envVars = {
+          NIX_CHROMIUM_EXTENSION_MAP = "@extmap@";
+        };
       }}
     '';
   };
diff --git a/pkgs/applications/networking/browsers/ungoogled-chromium/common.nix b/pkgs/applications/networking/browsers/ungoogled-chromium/common.nix
index 421d6bb745a0..bbbaaf837f16 100644
--- a/pkgs/applications/networking/browsers/ungoogled-chromium/common.nix
+++ b/pkgs/applications/networking/browsers/ungoogled-chromium/common.nix
@@ -164,6 +164,7 @@ let
       ./patches/no-build-timestamps.patch
       ./patches/widevine-79.patch
       ./patches/dont-use-ANGLE-by-default.patch
+      ./patches/consistent-extension-id-for-packaged-extensions.patch
       # Unfortunately, chromium regularly breaks on major updates and
       # then needs various patches backported in order to be compiled with GCC.
       # Good sources for such patches and other hints:
diff --git a/pkgs/applications/networking/browsers/ungoogled-chromium/patches/consistent-extension-id-for-packaged-extensions.patch b/pkgs/applications/networking/browsers/ungoogled-chromium/patches/consistent-extension-id-for-packaged-extensions.patch
new file mode 100644
index 000000000000..7c4c9c8a5cec
--- /dev/null
+++ b/pkgs/applications/networking/browsers/ungoogled-chromium/patches/consistent-extension-id-for-packaged-extensions.patch
@@ -0,0 +1,48 @@
+From 08188f4303c279861121e85d8d3a6402e6208683 Mon Sep 17 00:00:00 2001
+From: ryneeverett <ryneeverett@gmail.com>
+Date: Sat, 26 Sep 2020 14:04:43 +0000
+Subject: [PATCH] Consistent extension id's for packaged extensions
+
+Extension id's are generated from a hash of the extension path. In
+development this is fine as the extension is updated in place, but as a
+nix package this would cause state to be lost on every rebuild when the
+path changes.  Therefore we replace the path with the extension's name
+for the purposes of generating an id.
+---
+ components/crx_file/id_util.cc | 13 +++++++++++++
+ 1 file changed, 13 insertions(+)
+
+diff --git a/components/crx_file/id_util.cc b/components/crx_file/id_util.cc
+index a6250c1f60e6..c624b4162e94 100644
+--- a/components/crx_file/id_util.cc
++++ b/components/crx_file/id_util.cc
+@@ -8,6 +8,7 @@
+ 
+ #include "base/files/file_path.h"
+ #include "base/hash/sha1.h"
++#include "base/json/json_reader.h"
+ #include "base/strings/string_number_conversions.h"
+ #include "base/strings/string_util.h"
+ #include "build/build_config.h"
+@@ -62,6 +63,18 @@ std::string GenerateIdForPath(const base::FilePath& path) {
+   const base::StringPiece path_bytes(
+       reinterpret_cast<const char*>(new_path.value().data()),
+       new_path.value().size() * sizeof(base::FilePath::CharType));
++
++  const char* nix_map_chars = getenv("NIX_CHROMIUM_EXTENSION_MAP");
++  if (nix_map_chars) {
++    std::string nix_map_str(nix_map_chars);
++    const auto nix_map_json = base::JSONReader::Read(nix_map_str);
++    const auto* nix_store_mapped = nix_map_json->FindKey(path_bytes);
++    if (nix_store_mapped) {
++      std::string extension_name_str(nix_store_mapped->GetString());
++      return GenerateId(extension_name_str);
++    }
++  }
++
+   return GenerateId(path_bytes);
+ }
+ 
+-- 
+2.25.4
+
diff --git a/pkgs/applications/networking/browsers/ungoogled-chromium/plugins.nix b/pkgs/applications/networking/browsers/ungoogled-chromium/plugins.nix
index 4939dd94135f..bfcea26ba8c3 100644
--- a/pkgs/applications/networking/browsers/ungoogled-chromium/plugins.nix
+++ b/pkgs/applications/networking/browsers/ungoogled-chromium/plugins.nix
@@ -35,7 +35,7 @@ let
     shEsc = val: "'${replaceStrings ["'"] ["'\\''"] val}'";
     mkSh = val: "'${replaceStrings shSearch shReplace (shEsc val)}'";
     mkFlag = flag: ["--add-flags" (shEsc flag)];
-    mkEnvVar = key: val: ["--set" (shEsc key) (shEsc val)];
+    mkEnvVar = key: val: ["--set" (shEsc key) val];
     envList = mapAttrsToList mkEnvVar envVars;
     quoted = map mkSh (flatten ((map mkFlag flags) ++ envList));
   in ''
@@ -90,16 +90,25 @@ let
   extensions = stdenv.mkDerivation {
     name = "chromium-extensions";
     builder = let
-      extpaths = strings.concatStringsSep "," enableExtensions;
+      extensionLoadPaths = strings.concatStringsSep "," enableExtensions;
+
+      extensionPaths = map (ext: builtins.unsafeDiscardStringContext (toString ext)) enableExtensions;
+      stripHash = storePath: strings.concatStringsSep "-" (lists.drop 1 (lists.flatten (builtins.split "-" (lists.last (builtins.split "/" storePath)))));
+      getExtensionName = storePath: lib.lists.last (builtins.split "^chromium-extensions-" (builtins.parseDrvName (stripHash storePath)).name);
+      extMap = builtins.toJSON (listToAttrs (map (extPath: { name = toString extPath; value = getExtensionName extPath; }) extensionPaths));
     in pkgs.writeScript "builder.sh" ''
       source $stdenv/setup
 
-      extpaths=${extpaths}
+      extpaths="${extensionLoadPaths}"
+      extmap='${extMap}'
       ${mkPluginInfo {
-        allowedVars = [ "extpaths"];
+        allowedVars = [ "extpaths" "extmap" ];
         flags = [
           "--load-extension=@extpaths@"
         ];
+        envVars = {
+          NIX_CHROMIUM_EXTENSION_MAP = "@extmap@";
+        };
       }}
     '';
   };
