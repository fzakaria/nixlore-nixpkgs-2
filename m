From: "Yuriy Taraday" <yuriy.taraday@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] EBTKS: mark as broken on aarch64-darwin
Date: Fri, 21 Oct 2022 12:45:35 +0000
Message-ID: <197068.patch.b5eeff3c537b@nixpkgs.nixlore.dev>
In-Reply-To: <197068@nixpkgs.nixlore.dev>
References: <197068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197068/commits/b5eeff3c537bb48c47f363189b3679ef74831e78
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails with this error on all newer macOS SDKs according to
https://github.com/BIC-MNI/EBTKS/pull/7:

/tmp/nix-build-EBTKS-unstable-2017-09-23.drv-0/source/templates/EBTKS/SimpleArray.h:982:9: error: use of undeclared identifier 'finite'; did you mean 'isfinite'?
    if (FINITE(value)) {
        ^
---
 .../libraries/science/biology/EBTKS/default.nix     | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/libraries/science/biology/EBTKS/default.nix b/pkgs/development/libraries/science/biology/EBTKS/default.nix
index 2a832fc7c37a..dc8156e45a55 100644
--- a/pkgs/development/libraries/science/biology/EBTKS/default.nix
+++ b/pkgs/development/libraries/science/biology/EBTKS/default.nix
@@ -2,12 +2,12 @@
 
 stdenv.mkDerivation rec {
   pname = "EBTKS";
-  version  = "unstable-2017-09-23";
+  version = "unstable-2017-09-23";
 
   src = fetchFromGitHub {
-    owner  = "BIC-MNI";
-    repo   = pname;
-    rev    = "67e4e197d8a32d6462c9bdc7af44d64ebde4fb5c";
+    owner = "BIC-MNI";
+    repo = pname;
+    rev = "67e4e197d8a32d6462c9bdc7af44d64ebde4fb5c";
     sha256 = "1a1qw6i47fs1izx60l1ysabpmyx9j5sjnbdv8b47wi2xcc9i3hpq";
   };
 
@@ -21,6 +21,9 @@ stdenv.mkDerivation rec {
     description = "Library for working with MINC files";
     maintainers = with maintainers; [ bcdarwin ];
     platforms = platforms.unix;
-    license   = licenses.free;
+    # Compilation with libSystem 11+ fails because "finite" function is missing in "math.h"
+    # See https://github.com/BIC-MNI/EBTKS/pull/7
+    broken = stdenv.isDarwin && stdenv.isAarch64;
+    license = licenses.free;
   };
 }
