From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] squashfsTools: add patch for CVE-2021-40153
Date: Thu, 02 Sep 2021 19:14:11 +0000
Message-ID: <136495.patch.792dba27aa76@nixpkgs.nixlore.dev>
In-Reply-To: <136495@nixpkgs.nixlore.dev>
References: <136495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136495/commits/792dba27aa76ac860db711b293de947f72652914
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/filesystems/squashfs/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/tools/filesystems/squashfs/default.nix b/pkgs/tools/filesystems/squashfs/default.nix
index cddb1722584b..e13493760996 100644
--- a/pkgs/tools/filesystems/squashfs/default.nix
+++ b/pkgs/tools/filesystems/squashfs/default.nix
@@ -1,6 +1,7 @@
 { lib
 , stdenv
 , fetchFromGitHub
+, fetchpatch
 , zlib
 , xz
 , lz4
@@ -27,6 +28,12 @@ stdenv.mkDerivation rec {
     # c37bb4da4a5fa8c1cf114237ba364692dd522262, can be removed
     # when upgrading to the next version after 4.4
     ./0001-Mksquashfs-add-no-hardlinks-option.patch
+    (fetchpatch {
+      name = "CVE-2021-40153.patch";
+      url = "https://github.com/plougher/squashfs-tools/commit/79b5a555058eef4e1e7ff220c344d39f8cd09646.patch";
+      excludes = [ "squashfs-tools/unsquashfs.c" ];
+      sha256 = "1sqc076a2dp8w4pfpdmak0xy4ic364ln2ayngcbp5mp3k3jl3rlr";
+    })
   ] ++ lib.optional stdenv.isDarwin ./darwin.patch;
 
   buildInputs = [ zlib xz zstd lz4 lzo ];
