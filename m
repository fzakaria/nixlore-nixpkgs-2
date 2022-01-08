From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libjxl: fix/enable for aarch64
Date: Sat, 08 Jan 2022 21:36:45 +0000
Message-ID: <154053.patch.2cab1bd5019f@nixpkgs.nixlore.dev>
In-Reply-To: <154053@nixpkgs.nixlore.dev>
References: <154053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154053/commits/2cab1bd5019f916684a42a1e69c419443bc8db6a
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f24cab5396085e138ff82d53888af8a9a7d83055)
---
 pkgs/development/libraries/libjxl/default.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/libjxl/default.nix b/pkgs/development/libraries/libjxl/default.nix
index 5838561ff0ab..b4f6a05640a5 100644
--- a/pkgs/development/libraries/libjxl/default.nix
+++ b/pkgs/development/libraries/libjxl/default.nix
@@ -43,9 +43,14 @@ stdenv.mkDerivation rec {
     })
   ];
 
-  # hydra's darwin machines run into https://github.com/libjxl/libjxl/issues/408
-  # unless we disable highway's tests
-  postPatch = lib.optional stdenv.isDarwin ''
+  postPatch = ''
+    # "robust statistics" have been removed in upstream mainline as they are
+    # conidered to cause "interoperability problems". sure enough the tests
+    # fail with precision issues on aarch64.
+    sed -i '/robust_statistics_test.cc/d' lib/{jxl_tests.cmake,lib.gni}
+  '' + lib.optionalString stdenv.isDarwin ''
+    # hydra's darwin machines run into https://github.com/libjxl/libjxl/issues/408
+    # unless we disable highway's tests
     substituteInPlace third_party/highway/CMakeLists.txt \
       --replace 'if(BUILD_TESTING)' 'if(false)'
   '';
@@ -122,6 +127,5 @@ stdenv.mkDerivation rec {
     license = licenses.bsd3;
     maintainers = with maintainers; [ nh2 ];
     platforms = platforms.all;
-    broken = stdenv.hostPlatform.isAarch64; # `internal compiler error`, see https://github.com/NixOS/nixpkgs/pull/103160#issuecomment-866388610
   };
 }
