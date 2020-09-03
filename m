From: "Anders Kaseorg" <andersk@mit.edu>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_cryptsetup:_Build_with_an_lvm2_that=E2=80=99s_built?= =?utf-8?q?_with_udev?=
Date: Thu, 03 Sep 2020 08:48:06 +0000
Message-ID: <97002.patch.ab4a4690c738@nixpkgs.nixlore.dev>
In-Reply-To: <97002@nixpkgs.nixlore.dev>
References: <97002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97002/commits/ab4a4690c7387003a2c330513da6f278c59ae436
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently, taking one more step along the systemd → cryptsetup → lvm2 →
udev=systemd dependency cycle before breaking the chain allows the
installer.luksroot test to pass.

This is a bit ridiculous because we end up with this even stupider chain
in the runtime closure of lvm2:

lvm2 → systemd → cryptsetup → different lvm2 → different systemd

But it’s better than leaving nixos-unstable blocked forever while we
look for a better solution.  Fixes #96479.

Signed-off-by: Anders Kaseorg <andersk@mit.edu>
---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e1140be1057d..4f50d5f46046 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17237,7 +17237,7 @@ in
   cryptsetup = callPackage ../os-specific/linux/cryptsetup {
     # cryptsetup only really needs the devmapper component of cryptsetup
     # but itself is used as a library in systemd (=udev)
-    lvm2 = lvm2.override { udev = null; };
+    lvm2 = lvm2.override { udev = udev.override { cryptsetup = null; }; };
   };
 
   cramfsprogs = callPackage ../os-specific/linux/cramfsprogs { };
