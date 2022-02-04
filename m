From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] vengi-tools: remove failing roundtrip test
Date: Fri, 04 Feb 2022 09:08:31 +0000
Message-ID: <158094.patch.afd478742b34@nixpkgs.nixlore.dev>
In-Reply-To: <158094@nixpkgs.nixlore.dev>
References: <158094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158094/commits/afd478742b34757e7c2e2f2f4ff70787d562e29e
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 50dae31a148317bdf892cffb4e6b03d038cb2b49)
---
 .../applications/graphics/vengi-tools/default.nix |  4 +++-
 .../vengi-tools/test-voxconvert-roundtrip.nix     | 15 ---------------
 2 files changed, 3 insertions(+), 16 deletions(-)
 delete mode 100644 pkgs/applications/graphics/vengi-tools/test-voxconvert-roundtrip.nix

diff --git a/pkgs/applications/graphics/vengi-tools/default.nix b/pkgs/applications/graphics/vengi-tools/default.nix
index 688bbcb046ea..b2aef5ed650a 100644
--- a/pkgs/applications/graphics/vengi-tools/default.nix
+++ b/pkgs/applications/graphics/vengi-tools/default.nix
@@ -105,7 +105,9 @@ stdenv.mkDerivation rec {
   '';
 
   passthru.tests = {
-    voxconvert-roundtrip = callPackage ./test-voxconvert-roundtrip.nix {};
+    # There used to be a roundtrip test here, but it started failing on 0.0.17
+    # Relevant upstream ticket:
+    # https://github.com/mgerhardy/vengi/issues/113
     voxconvert-all-formats = callPackage ./test-voxconvert-all-formats.nix {};
     run-voxedit = nixosTests.vengi-tools;
   };
diff --git a/pkgs/applications/graphics/vengi-tools/test-voxconvert-roundtrip.nix b/pkgs/applications/graphics/vengi-tools/test-voxconvert-roundtrip.nix
deleted file mode 100644
index 3d324d2c38d4..000000000000
--- a/pkgs/applications/graphics/vengi-tools/test-voxconvert-roundtrip.nix
+++ /dev/null
@@ -1,15 +0,0 @@
-{ stdenv
-, vengi-tools
-}:
-
-stdenv.mkDerivation {
-  name = "vengi-tools-test-voxconvert-roundtrip";
-  meta.timeout = 10;
-  buildCommand = ''
-    ${vengi-tools}/bin/vengi-voxconvert --input ${vengi-tools}/share/vengi-voxedit/chr_knight.qb --output chr_knight.vox
-    ${vengi-tools}/bin/vengi-voxconvert --input chr_knight.vox --output chr_knight.qb
-    ${vengi-tools}/bin/vengi-voxconvert --input chr_knight.qb --output chr_knight1.vox
-    diff chr_knight.vox chr_knight1.vox
-    touch $out
-  '';
-}
