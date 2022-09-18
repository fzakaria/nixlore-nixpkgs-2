From: "Yureka" <yuka@yuka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgsCross.armv7l-hf-multiplatform.ubootClearfog: fix build
Date: Sun, 18 Sep 2022 13:12:42 +0000
Message-ID: <191798.patch.d77e00f5003a@nixpkgs.nixlore.dev>
In-Reply-To: <191798@nixpkgs.nixlore.dev>
References: <191798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191798/commits/d77e00f5003aee22e2891541e0d770eac1b82720
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds ncurses to nativeBuildInputs as well to fix cross-compilation
---
 pkgs/misc/uboot/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/misc/uboot/default.nix b/pkgs/misc/uboot/default.nix
index 579ef6a30dd5..8f16f943d740 100644
--- a/pkgs/misc/uboot/default.nix
+++ b/pkgs/misc/uboot/default.nix
@@ -60,6 +60,7 @@ let
     '';
 
     nativeBuildInputs = [
+      ncurses # tools/kwboot
       bc
       bison
       dtc
