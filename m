From: "Pegasust" <pegasucksgg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] xcbuild: also add .passthru.toolchain to be drv
Date: Sun, 09 Jul 2023 08:09:35 +0000
Message-ID: <242431.patch.114b5dfc11d7@nixpkgs.nixlore.dev>
In-Reply-To: <242431@nixpkgs.nixlore.dev>
References: <242431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242431/commits/114b5dfc11d73a79d4645fd35297f6e2201a1b51
X-GitHub-Login: Pegasust
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/xcbuild/wrapper.nix | 15 +++++++--------
 1 file changed, 7 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/tools/xcbuild/wrapper.nix b/pkgs/development/tools/xcbuild/wrapper.nix
index 309781d66e7e..1fe3d15be580 100644
--- a/pkgs/development/tools/xcbuild/wrapper.nix
+++ b/pkgs/development/tools/xcbuild/wrapper.nix
@@ -105,6 +105,11 @@ fi
     '';
   };
 
+  default-toolchain = runCommand "xcodebuild-xctoolchain-${xcbuild.version}" {} ''
+    mkdir -p $out
+    cp -r ${toolchains}/XcodeDefault.xctoolchain/* $out
+  '';
+
 in
 
 runCommand "xcodebuild-${xcbuild.version}" {
@@ -112,17 +117,11 @@ runCommand "xcodebuild-${xcbuild.version}" {
   inherit (xcbuild) meta;
 
   # ensure that the toolchain goes in PATH
-  propagatedBuildInputs = [
-    (runCommand "xcodebuild-xctoolchain-${xcbuild.version}" {} ''
-      mkdir -p $out
-      cp -r "${toolchains}/XcodeDefault.xctoolchain" $out
-    ''
-    )
-  ];
+  propagatedBuildInputs = [ default-toolchain ];
 
   passthru = {
     inherit xcbuild xcrun;
-    toolchain = "${toolchains}/XcodeDefault.xctoolchain";
+    toolchain = default-toolchain;
     sdk = "${sdks}/${sdkName}";
     platform = "${platforms}/${xcodePlatform}.platform";
   };
