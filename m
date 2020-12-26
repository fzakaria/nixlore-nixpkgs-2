From: "Andreas" <hamburger1984@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/40] ark: add dependency lzma
Date: Sat, 26 Dec 2020 21:04:22 +0000
Message-ID: <107666.patch.7c7df5e48af4@nixpkgs.nixlore.dev>
In-Reply-To: <107666@nixpkgs.nixlore.dev>
References: <107666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107666/commits/7c7df5e48af4ebe93e0171160e6aa5d3ad6ae5b4
X-GitHub-Login: hamburger1984
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/kde/ark/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/kde/ark/default.nix b/pkgs/applications/kde/ark/default.nix
index 69a56254d65b..73571bad9610 100644
--- a/pkgs/applications/kde/ark/default.nix
+++ b/pkgs/applications/kde/ark/default.nix
@@ -9,7 +9,7 @@
   libarchive, libzip,
 
   # Archive tools
-  p7zip, lrzip,
+  p7zip, lrzip, lzma,
 
   # Unfree tools
   unfreeEnableUnrar ? false, unrar,
@@ -30,7 +30,7 @@ mkDerivation {
 
   outputs = [ "out" "dev" ];
   nativeBuildInputs = [ extra-cmake-modules kdoctools ];
-  buildInputs = [ libarchive libzip ] ++ extraTools;
+  buildInputs = [ libarchive libzip lzma ] ++ extraTools;
   propagatedBuildInputs = [
     breeze-icons karchive kconfig kcrash kdbusaddons khtml ki18n kiconthemes kio
     kitemmodels kparts kpty kservice kwidgetsaddons
