From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] liblouis: add patches for CVE-2023-26767, CVE-2023-26768 & CVE-2023-26769
Date: Fri, 14 Apr 2023 20:01:09 +0000
Message-ID: <226189.patch.08a35f8a9c34@nixpkgs.nixlore.dev>
In-Reply-To: <226189@nixpkgs.nixlore.dev>
References: <226189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226189/commits/08a35f8a9c34274fad45c26e91137df5d9c3f0f7
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/liblouis/default.nix            | 20 +++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/pkgs/development/libraries/liblouis/default.nix b/pkgs/development/libraries/liblouis/default.nix
index 3b6abeb37710..93748e07e93a 100644
--- a/pkgs/development/libraries/liblouis/default.nix
+++ b/pkgs/development/libraries/liblouis/default.nix
@@ -1,4 +1,5 @@
 { fetchFromGitHub
+, fetchpatch
 , lib
 , stdenv
 , autoreconfHook
@@ -26,6 +27,25 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-jXNhHzydWaMhFbEKoFHyZ77GCvAqxyT3P0xIAgFlTzY=";
   };
 
+  patches = [
+    (fetchpatch {
+      name = "CVE-2023-26767.patch";
+      url = "https://github.com/liblouis/liblouis/commit/517f6f1f35fc5c57ac2f045caa168191bdeaadde.patch";
+      excludes = [ "NEWS" ];
+      sha256 = "sha256-qNFDHIEvSVIkZ3kjHYQtk7+KQ36TnBUJhxEZmZHapoA=";
+    })
+    (fetchpatch {
+      name = "CVE-2023-26768.patch";
+      url = "https://github.com/liblouis/liblouis/commit/21a2ee76d5de1ab3ce789ef18106343c8e65a175.patch";
+      sha256 = "sha256-nFt56Mh9ZUxqcOgykgTaq0Va1nq5VWBuwU7O+Fq+dp0=";
+    })
+    (fetchpatch {
+      name = "CVE-2023-26769.patch";
+      url = "https://github.com/liblouis/liblouis/commit/b2e2995d1600e1d3b2131d4a2c5a57927d795608.patch";
+      sha256 = "sha256-BSHexbFqed6RYodapEXwOEA0YmzJCByBsRsNJbeM5dY=";
+    })
+  ];
+
   nativeBuildInputs = [
     autoreconfHook
     pkg-config
