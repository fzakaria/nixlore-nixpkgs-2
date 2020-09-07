From: =?utf-8?q?Christian_K=C3=B6gler?= <christian.koegler@esg.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] redo-c: Add patch which fixes implicit job lease detection
Date: Mon, 07 Sep 2020 21:33:22 +0000
Message-ID: <97403.patch.da382f565704@nixpkgs.nixlore.dev>
In-Reply-To: <97403@nixpkgs.nixlore.dev>
References: <97403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97403/commits/da382f565704b32baf271340cda7a1c11525625a
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/build-managers/redo-c/default.nix            | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/build-managers/redo-c/default.nix b/pkgs/development/tools/build-managers/redo-c/default.nix
index 1480f32a50f3..631d53de3b55 100644
--- a/pkgs/development/tools/build-managers/redo-c/default.nix
+++ b/pkgs/development/tools/build-managers/redo-c/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchFromGitHub }:
+{ stdenv, fetchFromGitHub, fetchpatch }:
 stdenv.mkDerivation rec {
   pname = "redo-c";
   version = "0.2";
@@ -10,6 +10,14 @@ stdenv.mkDerivation rec {
     sha256 = "11wc2sgw1ssdm83cjdc6ndnp1bv5mzhbw7njw47mk7ri1ic1x51b";
   };
 
+  patches = [
+    # Fix non implicit job lease detection. Remove with the next release.
+    (fetchpatch {
+      url = "https://github.com/leahneukirchen/redo-c/commit/3a3f0056f357b4fa2b9f725725806d370395ff39.patch";
+      sha256 = "039hnlwr9gmngsfjvc5fz3zclq32656j8g0njsvl9r3bfxq3ydj5";
+    })
+  ];
+
   postPatch = ''
     cp '${./Makefile}' Makefile
   '';
