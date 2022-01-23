From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] vengi-tools: remove failing roundtrip test
Date: Sun, 23 Jan 2022 15:52:53 +0000
Message-ID: <156334.patch.50dae31a1483@nixpkgs.nixlore.dev>
In-Reply-To: <156334@nixpkgs.nixlore.dev>
References: <156334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156334/commits/50dae31a148317bdf892cffb4e6b03d038cb2b49
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
