From: =?utf-8?q?Andr=C3=A9-Patrick_Bubel?= <code@apb.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prusa-slicer: disable building of test_voronoi.cpp
Date: Tue, 16 Aug 2022 10:45:10 +0000
Message-ID: <186931.patch.a23d5aa0b565@nixpkgs.nixlore.dev>
In-Reply-To: <186931@nixpkgs.nixlore.dev>
References: <186931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186931/commits/a23d5aa0b5655487b5f39f8ee38aaec71d9a26db
X-GitHub-Login: Moredread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disable test_voronoi.cpp as the assembler hangs during build,
likely due to commit e682dd84cff5d2420fcc0a40508557477f6cc9d3

See issue #185808 for details.
---
 pkgs/applications/misc/prusa-slicer/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/applications/misc/prusa-slicer/default.nix b/pkgs/applications/misc/prusa-slicer/default.nix
index 679b77157cd0..5343b529b339 100644
--- a/pkgs/applications/misc/prusa-slicer/default.nix
+++ b/pkgs/applications/misc/prusa-slicer/default.nix
@@ -126,6 +126,11 @@ stdenv.mkDerivation rec {
     # Since version 2.5.0 of nlopt we need to link to libnlopt, as libnlopt_cxx
     # now seems to be integrated into the main lib.
     sed -i 's|nlopt_cxx|nlopt|g' cmake/modules/FindNLopt.cmake
+
+    # Disable test_voronoi.cpp as the assembler hangs during build,
+    # likely due to commit e682dd84cff5d2420fcc0a40508557477f6cc9d3
+    # See issue #185808 for details.
+    sed -i 's|test_voronoi.cpp||g' tests/libslic3r/CMakeLists.txt
   '';
 
   src = fetchFromGitHub {
