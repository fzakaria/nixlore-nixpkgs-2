From: "Zhaofeng Li" <hello@zhaofeng.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] bambu-studio: 01.07.00.65 -> 01.07.06.92
Date: Sat, 17 Dec 2022 07:59:36 +0000
Message-ID: <206495.patch.be7cc9880fba@nixpkgs.nixlore.dev>
In-Reply-To: <206495@nixpkgs.nixlore.dev>
References: <206495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206495/commits/be7cc9880fba67f9877382208e2aba02ac8df358
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The OpenSSL pin is no longer needed.
---
 pkgs/applications/misc/bambu-studio/default.nix | 4 ++--
 pkgs/top-level/all-packages.nix                 | 6 ------
 2 files changed, 2 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/misc/bambu-studio/default.nix b/pkgs/applications/misc/bambu-studio/default.nix
index f1704aa3c181..191aa4659a88 100644
--- a/pkgs/applications/misc/bambu-studio/default.nix
+++ b/pkgs/applications/misc/bambu-studio/default.nix
@@ -51,13 +51,13 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "bambu-studio";
-  version = "01.07.00.65";
+  version = "01.07.06.92";
 
   src = fetchFromGitHub {
     owner = "bambulab";
     repo = "BambuStudio";
     rev = "v${version}";
-    hash = "sha256-IYkfKumi9gy1pQ5FnOzbbozTbjd1HY/xu19hrv8Bs6s=";
+    hash = "sha256-6GpPBVPXPcdZ/YvG1RNaBS1DMNp7nbRH5IP1/Z4CJCc=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7e368eaf959f..f71fa8be5792 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -35487,15 +35487,9 @@ with pkgs;
   bambu-studio = callPackage ../applications/misc/bambu-studio {
     inherit (gst_all_1) gstreamer gst-plugins-base gst-plugins-bad;
 
-    # Needs to be the same version as in the closed-source networking plugin.
-    curl = curl.override { openssl = openssl_1_1; };
-
     glew = glew-egl;
 
     wxGTK31 = wxGTK31.override {
-      # https://github.com/supermerill/SuperSlicer/issues/1093
-      #withEGL = false;
-
       withCurl = true;
       withPrivateFonts = true;
       withWebKit = true;
