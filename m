From: "AveryanAlex" <alex@averyan.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] architectures: add x86_64 microarchitecture levels
Date: Thu, 06 Apr 2023 10:30:52 +0000
Message-ID: <224978.patch.aab490b001ba@nixpkgs.nixlore.dev>
In-Reply-To: <224978@nixpkgs.nixlore.dev>
References: <224978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224978/commits/aab490b001baa724b0606e37246c1cc13b0e714f
X-GitHub-Login: AveryanAlex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/systems/architectures.nix             | 12 +++++++++++-
 pkgs/build-support/cc-wrapper/default.nix | 12 ++++++++++--
 2 files changed, 21 insertions(+), 3 deletions(-)

diff --git a/lib/systems/architectures.nix b/lib/systems/architectures.nix
index 57b9184ca60c..074a59800859 100644
--- a/lib/systems/architectures.nix
+++ b/lib/systems/architectures.nix
@@ -4,6 +4,10 @@ rec {
   # gcc.arch to its features (as in /proc/cpuinfo)
   features = {
     default        = [ ];
+    # x86_64 Generic
+    x86-64-v2      = [ "sse3" "ssse3" "sse4_1" "sse4_2"                                                  ];
+    x86-64-v3      = [ "sse3" "ssse3" "sse4_1" "sse4_2"               "avx" "avx2"          "fma"        ];
+    x86-64-v4      = [ "sse3" "ssse3" "sse4_1" "sse4_2"               "avx" "avx2" "avx512" "fma"        ];
     # x86_64 Intel
     westmere       = [ "sse3" "ssse3" "sse4_1" "sse4_2"         "aes"                                    ];
     sandybridge    = [ "sse3" "ssse3" "sse4_1" "sse4_2"         "aes" "avx"                              ];
@@ -39,9 +43,15 @@ rec {
 
   # a superior CPU has all the features of an inferior and is able to build and test code for it
   inferiors = {
+    default        = [ ];
+
+    # x86_64 Generic
+    x86-64-v2      = [ ];
+    x86-64-v3      = [ "x86-64-v2"      ] ++ inferiors.x86-64-v2;
+    x86-64-v4      = [ "x86-64-v3"      ] ++ inferiors.x86-64-v3;
+
     # x86_64 Intel
     # https://gcc.gnu.org/onlinedocs/gcc/x86-Options.html
-    default        = [ ];
     westmere       = [ ];
     sandybridge    = [ "westmere"       ] ++ inferiors.westmere;
     ivybridge      = [ "sandybridge"    ] ++ inferiors.sandybridge;
diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
index d2a1ed39ee07..27998c919900 100644
--- a/pkgs/build-support/cc-wrapper/default.nix
+++ b/pkgs/build-support/cc-wrapper/default.nix
@@ -75,7 +75,11 @@ let
   isGccArchSupported = arch:
     if targetPlatform.isPower then false else # powerpc does not allow -march=
     if isGNU then
-      { # Intel
+      { # Generic
+        x86-64-v2      = versionAtLeast ccVersion "11.0";
+        x86-64-v3      = versionAtLeast ccVersion "11.0";
+        x86-64-v4      = versionAtLeast ccVersion "11.0";
+        # Intel
         skylake        = versionAtLeast ccVersion "6.0";
         skylake-avx512 = versionAtLeast ccVersion "6.0";
         cannonlake     = versionAtLeast ccVersion "8.0";
@@ -91,7 +95,11 @@ let
         znver3         = versionAtLeast ccVersion "11.0";
       }.${arch} or true
     else if isClang then
-      { # Intel
+      { # Generic
+        x86-64-v2      = versionAtLeast ccVersion "12.0";
+        x86-64-v3      = versionAtLeast ccVersion "12.0";
+        x86-64-v4      = versionAtLeast ccVersion "12.0";
+        # Intel
         cannonlake     = versionAtLeast ccVersion "5.0";
         icelake-client = versionAtLeast ccVersion "7.0";
         icelake-server = versionAtLeast ccVersion "7.0";
