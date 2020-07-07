From: "misuzu" <bakalolka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/lib/make-ext4-fs: fix nixos.sd_image_raspberrypi4.aarch64-linux build
Date: Tue, 07 Jul 2020 09:19:42 +0000
Message-ID: <92558.patch.447ea51a6ecb@nixpkgs.nixlore.dev>
In-Reply-To: <92558@nixpkgs.nixlore.dev>
References: <92558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92558/commits/447ea51a6ecb9f526daf5f37199be337312f9471
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/make-ext4-fs.nix | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/nixos/lib/make-ext4-fs.nix b/nixos/lib/make-ext4-fs.nix
index 74a6c134e64c..e761248fc103 100644
--- a/nixos/lib/make-ext4-fs.nix
+++ b/nixos/lib/make-ext4-fs.nix
@@ -39,15 +39,12 @@ pkgs.stdenv.mkDerivation {
 
       echo "Preparing store paths for image..."
 
-      # Create nix/store before copying path
+      mv ./files ./rootImage
+
+      # Create nix/store before copying paths
       mkdir -p ./rootImage/nix/store
 
       xargs -I % cp -a --reflink=auto % -t ./rootImage/nix/store/ < ${sdClosureInfo}/store-paths
-      (
-        GLOBIGNORE=".:.."
-        shopt -u dotglob
-        cp -a --reflink=auto ./files/* -t ./rootImage/
-      )
 
       # Also include a manifest of the closures in a format suitable for nix-store --load-db
       cp ${sdClosureInfo}/registration ./rootImage/nix-path-registration
