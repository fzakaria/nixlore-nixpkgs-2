From: "Ivan Jager" <aij+git@mrph.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixosTests.ceph: Test ceph-volume for both filestore and bluestore
Date: Mon, 28 Dec 2020 18:21:21 +0000
Message-ID: <107822.patch.650dda7f8f73@nixpkgs.nixlore.dev>
In-Reply-To: <107822@nixpkgs.nixlore.dev>
References: <107822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107822/commits/650dda7f8f73071a37535b00b741fcc7411d03a0
X-GitHub-Login: aij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ceph-volume insists on using an exernal XFS journal when using
filestore.
---
 nixos/tests/ceph-single-node.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/tests/ceph-single-node.nix b/nixos/tests/ceph-single-node.nix
index 29c557cdaf85..c07981c0cc7d 100644
--- a/nixos/tests/ceph-single-node.nix
+++ b/nixos/tests/ceph-single-node.nix
@@ -31,7 +31,7 @@ let
   generateHost = { pkgs, cephConfig, networkConfig, ... }: {
     virtualisation = {
       memorySize = 512;
-      emptyDiskImages = [ 20480 20480 20480 ];
+      emptyDiskImages = [ 20480 20480 20480 1024 ];
       vlans = [ 1 ];
     };
 
@@ -124,8 +124,8 @@ let
 
     # Bootstrap osd 2 and 3 as bluestore, using ceph-volume
     monA.succeed(
-        "ceph-volume lvm create --no-systemd --data /dev/vdc",
-        "ceph-volume lvm create --no-systemd --data /dev/vdd",
+        "ceph-volume lvm create --no-systemd --bluestore --data /dev/vdc",
+        "ceph-volume lvm create --no-systemd --filestore --data /dev/vdd --journal /dev/vde",
         "systemctl start ceph-osd-${cfg.osd1.name}",
         "systemctl start ceph-osd-${cfg.osd2.name}",
     )
