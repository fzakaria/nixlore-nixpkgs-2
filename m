From: "Gabriel Ebner" <gebner@gebner.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] marlin-calc: fix build with gcc 11
Date: Sat, 21 May 2022 14:55:02 +0000
Message-ID: <173895.patch.a45304532427@nixpkgs.nixlore.dev>
In-Reply-To: <173895@nixpkgs.nixlore.dev>
References: <173895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173895/commits/a45304532427215ecc983201b5e0829934e13e18
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/marlin-calc/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/tools/misc/marlin-calc/default.nix b/pkgs/tools/misc/marlin-calc/default.nix
index cdcdad99477a..38a4f4ffb358 100644
--- a/pkgs/tools/misc/marlin-calc/default.nix
+++ b/pkgs/tools/misc/marlin-calc/default.nix
@@ -11,6 +11,11 @@ stdenv.mkDerivation {
     sha256 = "14sqajm361gnrcqv84g7kbmyqm8pppbhqsabszc4j2cn7vbwkdg5";
   };
 
+  postPatch = ''
+    # missing header for gcc >= 11
+    sed -i '1i#include <limits>' Marlin/src/module/calc.cpp
+  '';
+
   buildPhase = ''
     cd Marlin/src
     c++ module/planner.cpp module/calc.cpp feature/fwretract.cpp \
