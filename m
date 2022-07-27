From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] exiv2: disable addition-overflow test on isPower64 too
Date: Wed, 27 Jul 2022 16:49:02 +0000
Message-ID: <183116.patch.0148daf9d9da@nixpkgs.nixlore.dev>
In-Reply-To: <183116@nixpkgs.nixlore.dev>
References: <183116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183116/commits/0148daf9d9da8ac8cb0c84210ddd2103c11f52cf
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This test seems to depend on x86{_64} arithmetic overflow behavior; it
is disabled for Arm{32,64} and fails on powerpc64le as well.  All
other tests pass on powerpc64le.
---
 pkgs/development/libraries/exiv2/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/exiv2/default.nix b/pkgs/development/libraries/exiv2/default.nix
index 6fc48c2d4e44..5c499239ab2d 100644
--- a/pkgs/development/libraries/exiv2/default.nix
+++ b/pkgs/development/libraries/exiv2/default.nix
@@ -69,7 +69,7 @@ stdenv.mkDerivation rec {
     patchShebangs ../test/
     mkdir ../test/tmp
 
-    ${lib.optionalString stdenv.hostPlatform.isAarch ''
+    ${lib.optionalString (with stdenv.hostPlatform; isAarch || isPower64) ''
       # Fix tests on arm
       # https://github.com/Exiv2/exiv2/issues/933
       rm -f ../tests/bugfixes/github/test_CVE_2018_12265.py
