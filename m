From: "Zhaofeng Li" <hello@zhaofeng.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] bambu-studio: 01.06.02.04 -> 01.07.00.65
Date: Sat, 17 Dec 2022 07:59:35 +0000
Message-ID: <206495.patch.49917d2e6a65@nixpkgs.nixlore.dev>
In-Reply-To: <206495@nixpkgs.nixlore.dev>
References: <206495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206495/commits/49917d2e6a65a14c6e49ea6d727b7b06f695e06c
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/bambu-studio/default.nix | 13 ++-----------
 1 file changed, 2 insertions(+), 11 deletions(-)

diff --git a/pkgs/applications/misc/bambu-studio/default.nix b/pkgs/applications/misc/bambu-studio/default.nix
index 537236a9902f..f1704aa3c181 100644
--- a/pkgs/applications/misc/bambu-studio/default.nix
+++ b/pkgs/applications/misc/bambu-studio/default.nix
@@ -51,13 +51,13 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "bambu-studio";
-  version = "01.06.02.04";
+  version = "01.07.00.65";
 
   src = fetchFromGitHub {
     owner = "bambulab";
     repo = "BambuStudio";
     rev = "v${version}";
-    hash = "sha256-k2/0ukIVjGhUUKhaJCldTRsQcHwX/mL2ROVaiTkv/eg=";
+    hash = "sha256-IYkfKumi9gy1pQ5FnOzbbozTbjd1HY/xu19hrv8Bs6s=";
   };
 
   nativeBuildInputs = [
@@ -105,15 +105,6 @@ stdenv.mkDerivation rec {
   patches = [
     # Fix for webkitgtk linking
     ./0001-not-for-upstream-CMakeLists-Link-against-webkit2gtk-.patch
-
-    # Fix null pointer deref with wxTranslations::Get()
-    #
-    # https://github.com/bambulab/BambuStudio/pull/1906
-    (fetchpatch {
-      name = "Initialize-locale-before-wxTranslations-Get.patch";
-      url = "https://github.com/zhaofengli/BambuStudio/commit/04728a14433ebd3b36032210c1ef806c63101166.patch";
-      hash = "sha256-9rk/qaDMqqN9aaK0E1ElKz1qUkznOEBlgeMSE48wQh8=";
-    })
   ];
 
   doCheck = true;
