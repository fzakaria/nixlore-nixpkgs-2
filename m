From: "Arian van Putten" <arian.vanputten@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/48] nixos/systemd: remove local-fs.target, swap.target from multi-user.target
Date: Tue, 21 Dec 2021 15:35:27 +0000
Message-ID: <151587.patch.1084b163cf07@nixpkgs.nixlore.dev>
In-Reply-To: <151587@nixpkgs.nixlore.dev>
References: <151587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151587/commits/1084b163cf0720ae9a7f48223ca023344b754e18
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since https://github.com/NixOS/nixpkgs/pull/56184/files  local-fs.target
is already pulled in by sysinit.target

swap.target has always already been pulled in by sysinit.target

(cherry picked from commit b4d7911263af4c22ace4a67d50e657fb0cea639d)
---
 nixos/modules/system/boot/systemd-lib.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/system/boot/systemd-lib.nix b/nixos/modules/system/boot/systemd-lib.nix
index 6c4d27018eed..6e3f9e681881 100644
--- a/nixos/modules/system/boot/systemd-lib.nix
+++ b/nixos/modules/system/boot/systemd-lib.nix
@@ -228,8 +228,8 @@ in rec {
         mkdir -p $out/getty.target.wants/
         ln -s ../autovt@tty1.service $out/getty.target.wants/
 
-        ln -s ../local-fs.target ../remote-fs.target \
-        ../nss-lookup.target ../nss-user-lookup.target ../swap.target \
+        ln -s ../remote-fs.target \
+        ../nss-lookup.target ../nss-user-lookup.target \
         $out/multi-user.target.wants/
       ''}
     ''; # */
