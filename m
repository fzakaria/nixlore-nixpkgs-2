From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freeimage: add patch for CVE-2021-33367
Date: Fri, 07 Apr 2023 11:59:14 +0000
Message-ID: <225150.patch.7de0232741c9@nixpkgs.nixlore.dev>
In-Reply-To: <225150@nixpkgs.nixlore.dev>
References: <225150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225150/commits/7de0232741c964b10508e4e7c7dab746e9037c8d
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/freeimage/CVE-2021-33367.patch  | 19 +++++++++++++++++++
 .../libraries/freeimage/default.nix           |  1 +
 2 files changed, 20 insertions(+)
 create mode 100644 pkgs/development/libraries/freeimage/CVE-2021-33367.patch

diff --git a/pkgs/development/libraries/freeimage/CVE-2021-33367.patch b/pkgs/development/libraries/freeimage/CVE-2021-33367.patch
new file mode 100644
index 000000000000..a56c0166cc0e
--- /dev/null
+++ b/pkgs/development/libraries/freeimage/CVE-2021-33367.patch
@@ -0,0 +1,19 @@
+diff --git a/Source/Metadata/Exif.cpp b/Source/Metadata/Exif.cpp
+index 62af18c..cac0e46 100644
+--- a/Source/Metadata/Exif.cpp
++++ b/Source/Metadata/Exif.cpp
+@@ -719,8 +719,13 @@ jpeg_read_exif_dir(FIBITMAP *dib, const BYTE *tiffp, DWORD dwOffsetIfd0, DWORD d
+ 	//
+ 
+ 	const WORD entriesCount0th = ReadUint16(msb_order, ifd0th);
++
++	const BYTE* de_addr = DIR_ENTRY_ADDR(ifd0th, entriesCount0th);
++	if(de_addr+4 >= (BYTE*)(dwLength + ifd0th - tiffp)) {
++		return TRUE; //< no thumbnail
++	}
+ 	
+-	DWORD next_offset = ReadUint32(msb_order, DIR_ENTRY_ADDR(ifd0th, entriesCount0th));
++	DWORD next_offset = ReadUint32(msb_order, de_addr);
+ 	if((next_offset == 0) || (next_offset >= dwLength)) {
+ 		return TRUE; //< no thumbnail
+ 	}
diff --git a/pkgs/development/libraries/freeimage/default.nix b/pkgs/development/libraries/freeimage/default.nix
index dd5056ced93f..0818439a8d0f 100644
--- a/pkgs/development/libraries/freeimage/default.nix
+++ b/pkgs/development/libraries/freeimage/default.nix
@@ -21,6 +21,7 @@ stdenv.mkDerivation {
   patches = [
     ./unbundle.diff
     ./libtiff-4.4.0.diff
+    ./CVE-2021-33367.patch
   ];
 
   postPatch = ''
