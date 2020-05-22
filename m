From: "ajs124" <git@ajs124.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/18] lvm2: dmeventd depends on cmdlib
Date: Fri, 22 May 2020 01:37:09 +0000
Message-ID: <88565.patch.44c2cdf0311b@nixpkgs.nixlore.dev>
In-Reply-To: <88565@nixpkgs.nixlore.dev>
References: <88565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88565/commits/44c2cdf0311be5371ec51ff7679a0502f83a54f8
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/lvm2/default.nix | 3 +++
 pkgs/top-level/all-packages.nix         | 5 ++++-
 2 files changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/lvm2/default.nix b/pkgs/os-specific/linux/lvm2/default.nix
index 8797b256e3cf..8b6cb754077c 100644
--- a/pkgs/os-specific/linux/lvm2/default.nix
+++ b/pkgs/os-specific/linux/lvm2/default.nix
@@ -10,6 +10,9 @@
 , udev ? null
 }:
 
+# configure: error: --enable-dmeventd requires --enable-cmdlib to be used as well
+assert enable_dmeventd -> enable_cmdlib;
+
 stdenv.mkDerivation rec {
   pname = "lvm2";
   version = "2.03.09";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e232e3ec836f..d67ab9adb930 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16394,7 +16394,10 @@ in
   directvnc = callPackage ../os-specific/linux/directvnc { };
 
   dmraid = callPackage ../os-specific/linux/dmraid {
-    lvm2 = lvm2.override {enable_dmeventd = true;};
+    lvm2 = lvm2.override {
+      enable_cmdlib = true;
+      enable_dmeventd = true;
+    };
   };
 
   drbd = callPackage ../os-specific/linux/drbd { };
