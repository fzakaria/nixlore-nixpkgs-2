From: "Ian McFarlane" <i.mcfarlane2002@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] chromium: added patch for declarative extension installation
Date: Tue, 23 Aug 2022 20:37:33 +0000
Message-ID: <188086.patch.5ad829df59d5@nixpkgs.nixlore.dev>
In-Reply-To: <188086@nixpkgs.nixlore.dev>
References: <188086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188086/commits/5ad829df59d58f520d3289c1a8e3d8eeb2b32b79
X-GitHub-Login: the-argus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/browsers/chromium/common.nix   |  4 +++
 .../patches/extension-search-path.patch       | 25 +++++++++++++++++++
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/applications/networking/browsers/chromium/patches/extension-search-path.patch

diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix
index 1cfc90dd4f14..7583950f060e 100644
--- a/pkgs/applications/networking/browsers/chromium/common.nix
+++ b/pkgs/applications/networking/browsers/chromium/common.nix
@@ -160,6 +160,10 @@ let
       ./patches/no-build-timestamps.patch
       # For bundling Widevine (DRM), might be replaceable via bundle_widevine_cdm=true in gnFlags:
       ./patches/widevine-79.patch
+      # for declarative extension installation
+      # (search for extensions at CHROMIUM_EXTENSION_DIRECTORY instead of 
+      # /usr/share/chromium/extensions)
+      ./patches/extension-search-path.patch
     ];
 
     postPatch = ''
diff --git a/pkgs/applications/networking/browsers/chromium/patches/extension-search-path.patch b/pkgs/applications/networking/browsers/chromium/patches/extension-search-path.patch
new file mode 100644
index 000000000000..e092b039eb85
--- /dev/null
+++ b/pkgs/applications/networking/browsers/chromium/patches/extension-search-path.patch
@@ -0,0 +1,25 @@
+--- a/chrome/common/chrome_paths.cc
++++ b/chrome/common/chrome_paths.cc
+@@ -4,6 +4,7 @@
+ 
+ #include "chrome/common/chrome_paths.h"
+ 
++#include "base/environment.h"
+ #include "base/files/file_util.h"
+ #include "base/logging.h"
+ #include "base/native_library.h"
+@@ -511,7 +512,13 @@
+ #endif
+ #if defined(OS_LINUX) || defined(OS_CHROMEOS)
+     case chrome::DIR_STANDALONE_EXTERNAL_EXTENSIONS: {
+-      cur = base::FilePath(kFilepathSinglePrefExtensions);
++      std::unique_ptr<base::Environment> environment(base::Environment::Create());
++      std::string extension_dir;
++      if (environment->GetVar("CHROMIUM_EXTENSION_DIRECTORY", &extension_dir)) {
++        cur = base::FilePath(extension_dir);
++      } else {
++        cur = base::FilePath(kFilepathSinglePrefExtensions);
++      }
+       break;
+     }
+ #endif
