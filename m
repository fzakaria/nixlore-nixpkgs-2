From: "Justin Evankovich" <justinevankovich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/11] Removed dependency on fakeroot for make-f2fs-fs.nix
Date: Sun, 06 Dec 2020 01:04:47 +0000
Message-ID: <106031.patch.87579a78cde1@nixpkgs.nixlore.dev>
In-Reply-To: <106031@nixpkgs.nixlore.dev>
References: <106031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106031/commits/87579a78cde1417bb8a7e35a8a2a0d075d422807
X-GitHub-Login: jevankovich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/make-f2fs-fs.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/nixos/lib/make-f2fs-fs.nix b/nixos/lib/make-f2fs-fs.nix
index 509c05d1ea24..38a5f21d860d 100644
--- a/nixos/lib/make-f2fs-fs.nix
+++ b/nixos/lib/make-f2fs-fs.nix
@@ -16,7 +16,6 @@
 , uuid ? "44444444-4444-4444-8888-888888888888"
 , f2fs-tools
 , perl
-, fakeroot
 }:
 
 let
@@ -25,7 +24,7 @@ in
 pkgs.stdenv.mkDerivation {
   name = "f2fs-fs.img${lib.optionalString compressImage ".zst"}";
 
-  nativeBuildInputs = [ f2fs-tools perl fakeroot ]
+  nativeBuildInputs = [ f2fs-tools perl ]
   ++ lib.optional compressImage zstd;
 
   buildCommand =
@@ -64,7 +63,7 @@ pkgs.stdenv.mkDerivation {
       truncate -s $bytes $img
 
       mkfs.f2fs -l ${volumeLabel} -U ${uuid} -T 1 $img
-      fakeroot sload.f2fs -T 1 -f ./rootImage $img
+      sload.f2fs -T 1 -f ./rootImage $img
 
       # I have ended up with corrupted images sometimes, I suspect that happens when the build machine's disk gets full during the build.
       if ! fsck.f2fs $img; then
