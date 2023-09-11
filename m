From: "rnhmjoj" <rnhmjoj@inventati.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] anbox: always use postmarket OS images
Date: Mon, 11 Sep 2023 06:34:25 +0000
Message-ID: <254512.patch.705b998b83cf@nixpkgs.nixlore.dev>
In-Reply-To: <254512@nixpkgs.nixlore.dev>
References: <254512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254512/commits/705b998b83cf05219c9f69dd6b6514eb5cbd4081
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/anbox.nix                        |  4 ----
 pkgs/os-specific/linux/anbox/anbox-image.nix | 19 -------------------
 pkgs/os-specific/linux/anbox/default.nix     |  2 --
 3 files changed, 25 deletions(-)
 delete mode 100644 pkgs/os-specific/linux/anbox/anbox-image.nix

diff --git a/nixos/tests/anbox.nix b/nixos/tests/anbox.nix
index d78f63ec761f..dfd6c13d9318 100644
--- a/nixos/tests/anbox.nix
+++ b/nixos/tests/anbox.nix
@@ -16,10 +16,6 @@
 
     virtualisation.anbox.enable = true;
     boot.kernelPackages = pkgs.linuxPackages_5_15;
-
-    # The AArch64 anbox image will not start.
-    # Meanwhile the postmarketOS images work just fine.
-    virtualisation.anbox.image = pkgs.anbox.postmarketos-image;
     virtualisation.memorySize = 2500;
   };
 
diff --git a/pkgs/os-specific/linux/anbox/anbox-image.nix b/pkgs/os-specific/linux/anbox/anbox-image.nix
deleted file mode 100644
index 77bcd8a09f78..000000000000
--- a/pkgs/os-specific/linux/anbox/anbox-image.nix
+++ /dev/null
@@ -1,19 +0,0 @@
-{ stdenv, fetchurl }:
-
-let
-  imgroot = "https://build.anbox.io/android-images";
-in
-  {
-    armv7l-linux = fetchurl {
-      url = imgroot + "/2017/06/12/android_1_armhf.img";
-      sha256 = "1za4q6vnj8wgphcqpvyq1r8jg6khz7v6b7h6ws1qkd5ljangf1w5";
-    };
-    aarch64-linux = fetchurl {
-      url = imgroot + "/2017/08/04/android_1_arm64.img";
-      sha256 = "02yvgpx7n0w0ya64y5c7bdxilaiqj9z3s682l5s54vzfnm5a2bg5";
-    };
-    x86_64-linux = fetchurl {
-      url = imgroot + "/2018/07/19/android_amd64.img";
-      sha256 = "1jlcda4q20w30cm9ikm6bjq01p547nigik1dz7m4v0aps4rws13b";
-    };
-  }.${stdenv.system} or (throw "Unsupported platform ${stdenv.system}")
diff --git a/pkgs/os-specific/linux/anbox/default.nix b/pkgs/os-specific/linux/anbox/default.nix
index 7368079510d6..856664fed806 100644
--- a/pkgs/os-specific/linux/anbox/default.nix
+++ b/pkgs/os-specific/linux/anbox/default.nix
@@ -154,9 +154,7 @@ stdenv.mkDerivation rec {
   '';
 
   passthru.tests = { inherit (nixosTests) anbox; };
-
   passthru.image = callPackage ./postmarketos-image.nix { };
-  passthru.postmarketos-image = callPackage ./anbox-image.nix { };
 
   meta = with lib; {
     homepage = "https://anbox.io";
