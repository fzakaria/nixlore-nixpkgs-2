From: "Joshua Fern" <JoshuaFern@Protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] small changes
Date: Fri, 31 Dec 2021 13:45:21 +0000
Message-ID: <152936.patch.bc9f54774e5c@nixpkgs.nixlore.dev>
In-Reply-To: <152936@nixpkgs.nixlore.dev>
References: <152936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152936/commits/bc9f54774e5c2d6e9ffd6b0a0116427cf4776636
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/emulators/citra/base.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/misc/emulators/citra/base.nix b/pkgs/misc/emulators/citra/base.nix
index 20fbd2af7196..709d05e2b4cd 100644
--- a/pkgs/misc/emulators/citra/base.nix
+++ b/pkgs/misc/emulators/citra/base.nix
@@ -12,10 +12,12 @@
 , udevSupport      ? stdenv.isLinux,                      udev
 }:
 
-with lib;
-let compat-src = ./compatibility_list.json; # Updated 1/12/22 from https://api.citra-emu.org/gamedb/
+let
+  inherit (lib) optional;
+  compat-src = ./compatibility_list.json; # Updated 1/12/22 from https://api.citra-emu.org/gamedb/
 in stdenv.mkDerivation {
   inherit pname version src;
+
   cmakeFlags = [
     "-DBUILD_SHARED_LIBS=OFF"
     "-DCITRA_ENABLE_COMPATIBILITY_REPORTING=ON"
