From: "Justin Evankovich" <justinevankovich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] Removed dependency on faketime since f2fs tools have -T option
Date: Sun, 06 Dec 2020 01:04:46 +0000
Message-ID: <106031.patch.eb494608b4ee@nixpkgs.nixlore.dev>
In-Reply-To: <106031@nixpkgs.nixlore.dev>
References: <106031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106031/commits/eb494608b4ee4043947693a61aed8a0dc6567390
X-GitHub-Login: jevankovich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/make-f2fs-fs.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/nixos/lib/make-f2fs-fs.nix b/nixos/lib/make-f2fs-fs.nix
index f8d0f771b14d..509c05d1ea24 100644
--- a/nixos/lib/make-f2fs-fs.nix
+++ b/nixos/lib/make-f2fs-fs.nix
@@ -15,7 +15,6 @@
 , volumeLabel
 , uuid ? "44444444-4444-4444-8888-888888888888"
 , f2fs-tools
-, libfaketime
 , perl
 , fakeroot
 }:
@@ -26,7 +25,7 @@ in
 pkgs.stdenv.mkDerivation {
   name = "f2fs-fs.img${lib.optionalString compressImage ".zst"}";
 
-  nativeBuildInputs = [ f2fs-tools libfaketime perl fakeroot ]
+  nativeBuildInputs = [ f2fs-tools perl fakeroot ]
   ++ lib.optional compressImage zstd;
 
   buildCommand =
@@ -64,8 +63,8 @@ pkgs.stdenv.mkDerivation {
 
       truncate -s $bytes $img
 
-      faketime -f "1970-01-01 00:00:01" mkfs.f2fs -l ${volumeLabel} -U ${uuid} $img
-      faketime -f "1970-01-01 00:00:01" fakeroot sload.f2fs -f ./rootImage $img
+      mkfs.f2fs -l ${volumeLabel} -U ${uuid} -T 1 $img
+      fakeroot sload.f2fs -T 1 -f ./rootImage $img
 
       # I have ended up with corrupted images sometimes, I suspect that happens when the build machine's disk gets full during the build.
       if ! fsck.f2fs $img; then
