From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] cryptominisat: fix build on darwin
Date: Wed, 08 Jul 2020 04:53:13 +0000
Message-ID: <92681.patch.e3d703bb921c@nixpkgs.nixlore.dev>
In-Reply-To: <92681@nixpkgs.nixlore.dev>
References: <92681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92681/commits/e3d703bb921c482add5d6bd633990a00b729ccc0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../0001-fix-build-on-Nix-macOS.patch         | 29 +++++++++++++++++++
 .../science/logic/cryptominisat/default.nix   |  2 ++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/applications/science/logic/cryptominisat/0001-fix-build-on-Nix-macOS.patch

diff --git a/pkgs/applications/science/logic/cryptominisat/0001-fix-build-on-Nix-macOS.patch b/pkgs/applications/science/logic/cryptominisat/0001-fix-build-on-Nix-macOS.patch
new file mode 100644
index 000000000000..cbc30f832702
--- /dev/null
+++ b/pkgs/applications/science/logic/cryptominisat/0001-fix-build-on-Nix-macOS.patch
@@ -0,0 +1,29 @@
+From b1bfa51c4032b4eedc61b536c852b6ff2a295f07 Mon Sep 17 00:00:00 2001
+From: =?UTF-8?q?J=C3=B6rg=20Thalheim?= <joerg@thalheim.io>
+Date: Thu, 9 Jul 2020 08:08:25 +0100
+Subject: [PATCH] fix build on Nix/macOS
+MIME-Version: 1.0
+Content-Type: text/plain; charset=UTF-8
+Content-Transfer-Encoding: 8bit
+
+Signed-off-by: Jörg Thalheim <joerg@thalheim.io>
+---
+ python/CMakeLists.txt | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/python/CMakeLists.txt b/python/CMakeLists.txt
+index f549ca7..5a23f25 100644
+--- a/python/CMakeLists.txt
++++ b/python/CMakeLists.txt
+@@ -77,7 +77,7 @@ if (${CMAKE_SYSTEM_NAME} MATCHES "Windows")
+        ARGS setup.py build_ext --inplace
+        DEPENDS cryptominisat5
+    )
+-elseif (${CMAKE_SYSTEM_NAME} MATCHES "Darwin")
++elseif (${CMAKE_SYSTEM_NAME} MATCHES "Darwin" AND NOT DEFINED ENV{NIX_CC})
+     execute_process(COMMAND xcrun --show-sdk-path
+         OUTPUT_VARIABLE PY_OSX_SDK_PATH
+         OUTPUT_STRIP_TRAILING_WHITESPACE)
+-- 
+2.24.3 (Apple Git-128)
+
diff --git a/pkgs/applications/science/logic/cryptominisat/default.nix b/pkgs/applications/science/logic/cryptominisat/default.nix
index 20f266ec257b..d801d3fb8969 100644
--- a/pkgs/applications/science/logic/cryptominisat/default.nix
+++ b/pkgs/applications/science/logic/cryptominisat/default.nix
@@ -11,6 +11,8 @@ stdenv.mkDerivation rec {
     sha256 = "00hmxdlyhn7pwk9jlvc5g0l5z5xqfchjzf5jgn3pkj9xhl8yqq50";
   };
 
+  patches = [ ./0001-fix-build-on-Nix-macOS.patch ];
+
   buildInputs = [ python3 boost ];
   nativeBuildInputs = [ cmake xxd ];
 
