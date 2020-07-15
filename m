From: "Maximilian Huber" <gh@maxhbr.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fix make-ext4-fs.nix to work with empty files folder
Date: Wed, 15 Jul 2020 12:15:36 +0000
Message-ID: <93175.patch.50d06c55465e@nixpkgs.nixlore.dev>
In-Reply-To: <93175@nixpkgs.nixlore.dev>
References: <93175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93175/commits/50d06c55465e9ead52b80f47b411d6642ef045ee
X-GitHub-Login: maxhbr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since the file `nixos/modules/installer/cd-dvd/sd-image-raspberrypi4.nix`
specifies `sdImage.populateRootCommands = ""`, the folder `./files` is empty and
the glob `./files/*` is empty. As a result the `cp` command fails due to
missing operands.

Signed-off-by: Maximilian Huber <gh@maxhbr.de>
---
 nixos/lib/make-ext4-fs.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/lib/make-ext4-fs.nix b/nixos/lib/make-ext4-fs.nix
index 74a6c134e64c..9dd20047db3a 100644
--- a/nixos/lib/make-ext4-fs.nix
+++ b/nixos/lib/make-ext4-fs.nix
@@ -46,7 +46,9 @@ pkgs.stdenv.mkDerivation {
       (
         GLOBIGNORE=".:.."
         shopt -u dotglob
-        cp -a --reflink=auto ./files/* -t ./rootImage/
+        if [ "$(ls -A ./files)" ]; then
+          cp -a --reflink=auto ./files/* -t ./rootImage/
+        fi
       )
 
       # Also include a manifest of the closures in a format suitable for nix-store --load-db
