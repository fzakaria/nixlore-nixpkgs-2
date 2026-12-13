From: "staticdev" <staticdev-support@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] bazarr: 1.6.2 -> 1.6.3
Date: Sun, 13 Dec 2026 14:47:30 +0000
Message-ID: <601884.patch.8e055108fe04@nixpkgs.nixlore.dev>
In-Reply-To: <601884@nixpkgs.nixlore.dev>
References: <601884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601884/commits/8e055108fe04bb778926ec4f86ed7a4bfa9b79eb
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0226322eddb4cd5210715a03feeacd21620a85a1)
---
 pkgs/by-name/ba/bazarr/package.nix | 37 +++---------------------------
 1 file changed, 3 insertions(+), 34 deletions(-)

diff --git a/pkgs/by-name/ba/bazarr/package.nix b/pkgs/by-name/ba/bazarr/package.nix
index eb1f5d47d58e..18c7fa8a8409 100644
--- a/pkgs/by-name/ba/bazarr/package.nix
+++ b/pkgs/by-name/ba/bazarr/package.nix
@@ -3,7 +3,6 @@
   cacert,
   dart-sass,
   fetchFromGitHub,
-  fetchpatch2,
   ffmpeg,
   lib,
   nix-update-script,
@@ -14,45 +13,15 @@
 }:
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "bazarr";
-  version = "1.6.2";
+  version = "1.6.3";
 
   src = fetchFromGitHub {
     owner = "morpheus65535";
     repo = "bazarr";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-5bhNbLfuL1wzraO3UypRRstC1+ULTaFVNJC++Qov6AE=";
+    hash = "sha256-faD+Ps6FD+LrC2UkPwrnKhv3Puo9SA6vZ3pApre8ieM=";
   };
 
-  patches = [
-    (fetchpatch2 {
-      name = "CVE-2026-130156-1.patch";
-      url = "https://github.com/morpheus65535/bazarr/commit/4bd29252feebd0803e84cc3ce1bdd24c3a076ed4.patch?full_index=1";
-      hash = "sha256-B3fumL5keOIaP5xh0NmABij/vI3vKnwpZ/4eKJ4vjNQ=";
-    })
-    (fetchpatch2 {
-      name = "CVE-2026-130156-2.patch";
-      url = "https://github.com/morpheus65535/bazarr/commit/d84777c61a34a90a37238cfb566e7e8cd102d303.patch?full_index=1";
-      excludes = [ "tests/*" ];
-      hash = "sha256-yAOe40qOBib+8PeQP0827rZm3wGGZvr4BjrbS4h7FNs=";
-    })
-    (fetchpatch2 {
-      name = "CVE-2026-130156-3.patch";
-      url = "https://github.com/morpheus65535/bazarr/commit/768a5259202ea7bfa5a395d6b39a9e8eac88f817.patch?full_index=1";
-      excludes = [ "tests/*" ];
-      hash = "sha256-nKw26Jvd8Tlf3fEUI2BTvNPRJqVPnMV923nibXrY26k=";
-    })
-    (fetchpatch2 {
-      name = "GHSA-cf4p-fcvr-78pp-1.patch";
-      url = "https://github.com/morpheus65535/bazarr/commit/884bdf345464e14bf743c4cdab6d26b356227257.patch?full_index=1";
-      hash = "sha256-/IpbRGd3eju+lJel4Rfk01wtUGv5ZcESC2TcIJDqlhs=";
-    })
-    (fetchpatch2 {
-      name = "GHSA-cf4p-fcvr-78pp-2.patch";
-      url = "https://github.com/morpheus65535/bazarr/commit/e6c247edf7f9c94e6a953f9ed28c87ee975ee94e.patch?full_index=1";
-      hash = "sha256-X4yNLjFsbsEKCjk/P8Njb/jTz3mT6Zg8NsxozxF86uw=";
-    })
-  ];
-
   dependencies = with python3Packages; [
     lxml
     numpy
@@ -112,7 +81,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
       nodejs = nodejs_24;
 
-      npmDepsHash = "sha256-uvUXk5+/WOfFRuBnC/SQOkau+0uIkJ4OTofMXckmwzw=";
+      npmDepsHash = "sha256-4ilueICseCNoGqJMKhIv6PN827DddiN+Ct4BLxFY+MQ=";
 
       nativeBuildInputs = [ dart-sass ];
 
