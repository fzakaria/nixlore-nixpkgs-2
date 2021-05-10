From: "Keshav Kini" <keshav.kini@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ffms: add old version 2.23 to all-packages
Date: Mon, 10 May 2021 07:35:36 +0000
Message-ID: <122422.patch.74fb31c9b73c@nixpkgs.nixlore.dev>
In-Reply-To: <122422@nixpkgs.nixlore.dev>
References: <122422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122422/commits/74fb31c9b73c3dd4e9b2192f951c56fee4db2c27
X-GitHub-Login: kini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/ffms/default.nix | 2 +-
 pkgs/top-level/all-packages.nix             | 9 +++++++++
 2 files changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/ffms/default.nix b/pkgs/development/libraries/ffms/default.nix
index 283942df63f9..1d642984d713 100644
--- a/pkgs/development/libraries/ffms/default.nix
+++ b/pkgs/development/libraries/ffms/default.nix
@@ -26,7 +26,7 @@ stdenv.mkDerivation rec {
   ];
 
   preAutoreconf = ''
-    mkdir src/config
+    mkdir -p src/config
   '';
 
   buildInputs = [
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0334a03c75f6..f430159438f8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14433,6 +14433,15 @@ in
   ffmpeg-normalize = python3Packages.callPackage ../applications/video/ffmpeg-normalize { };
 
   ffms = callPackage ../development/libraries/ffms { };
+  ffms_2_23 = ffms.overrideAttrs (oldAttrs: rec {
+    version = "2.23";
+    src = fetchFromGitHub {
+      owner = "FFMS";
+      repo = "ffms2";
+      rev = version;
+      sha256 = "0dkz5b3gxq5p4xz0qqg6l2sigszrlsinz3skyf0ln4wf3zrvf8m5";
+    };
+  });
 
   fftw = callPackage ../development/libraries/fftw { };
   fftwSinglePrec = fftw.override { precision = "single"; };
