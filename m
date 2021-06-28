From: "bezmuth" <benkel97@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] Move from fetchGit to fetchFromGithub
Date: Mon, 28 Jun 2021 19:33:38 +0000
Message-ID: <128541.patch.c1c6bc62c1b6@nixpkgs.nixlore.dev>
In-Reply-To: <128541@nixpkgs.nixlore.dev>
References: <128541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128541/commits/c1c6bc62c1b613e16fee28969331c78ca4084484
X-GitHub-Login: bezmuth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/emulators/citra/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/misc/emulators/citra/default.nix b/pkgs/misc/emulators/citra/default.nix
index 1862fcd722ea..470e0471c470 100644
--- a/pkgs/misc/emulators/citra/default.nix
+++ b/pkgs/misc/emulators/citra/default.nix
@@ -1,14 +1,16 @@
-{ mkDerivation, lib, fetchgit, cmake, SDL2, qtbase, qtmultimedia, boost }:
+{ mkDerivation, lib, fetchgit, cmake, SDL2, qtbase, qtmultimedia, boost, fetchFromGitHub  }:
 
 mkDerivation {
   pname = "citra";
   version = "2021-06-22";
 
   # Submodules
-  src = fetchgit {
-    url = "https://github.com/citra-emu/citra";
-    rev = "5241032fc58b322e0ede29966dd28490ef0c3cb8";
+  src = fetchFromGitHub {
+    owner = "citra-emu";
+    repo = "citra";
+    rev = "afed4953bccfb9b39558cf196492c2558ca1f109";
     sha256 = "0rgwv5cabd6kkfbsak3fwbx7skkg0x31z4qs4c6afd6y4hda1vxv";
+    fetchSubmodules = true;
   };
 
   nativeBuildInputs = [ cmake ];
