From: "marius david" <marius@mariusdavid.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/24] haxePackages.hxcpp: update, fix parallel compilation
Date: Thu, 10 Mar 2022 17:34:21 +0000
Message-ID: <163583.patch.8a957a06e354@nixpkgs.nixlore.dev>
In-Reply-To: <163583@nixpkgs.nixlore.dev>
References: <163583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163583/commits/8a957a06e354e31cd97c9080fd26e8082c3e51dd
X-GitHub-Login: marius851000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/haxe-packages.nix | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/pkgs/top-level/haxe-packages.nix b/pkgs/top-level/haxe-packages.nix
index a7f356fc1de8..98ec1dcc13ea 100644
--- a/pkgs/top-level/haxe-packages.nix
+++ b/pkgs/top-level/haxe-packages.nix
@@ -89,8 +89,8 @@ in
 
   hxcpp = buildHaxeLib rec {
     libname = "hxcpp";
-    version = "4.2.1";
-    sha256 = "10ijb8wiflh46bg30gihg7fyxpcf26gibifmq5ylx0fam4r51lhp";
+    version = "4.3.2";
+    sha256 = "sha256-mm0JObjNgi9JSLRv7IUAZeMUFV2f8+7OG8FhRWtNlqQ=";
     postFixup = ''
       for f in $out/lib/haxe/${withCommas libname}/${withCommas version}/{,project/libs/nekoapi/}bin/Linux{,64}/*; do
         chmod +w "$f"
@@ -100,10 +100,16 @@ in
     '';
     setupHook = writeText "setup-hook.sh" ''
       if [ "$\{enableParallelBuilding-}" ]; then
-        export HXCPP_COMPILE_THREADS=$NIX_BUILD_CORES
+        HXCPP_COMPILE_THREADS=$NIX_BUILD_CORES
+        # This may called before NIX_BUILD_CORES is initialized in pkgs/stdenv/generic/setup.sh
+        if ((HXCPP_COMPILE_THREADS <= 0)); then
+          guess=$(nproc 2>/dev/null || true)
+          ((HXCPP_COMPILE_THREADS = guess <= 0 ? 1 : guess))
+        fi
       else
-        export HXCPP_COMPILE_THREADS=1
+        HXCPP_COMPILE_THREADS=1
       fi
+      export HXCPP_COMPILE_THREADS
     '';
     meta.description = "Runtime support library for the Haxe C++ backend";
   };
