From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] jfrog-cli: add changelog to meta
Date: Sun, 21 May 2023 08:01:01 +0000
Message-ID: <233174.patch.ec9e4dd188bd@nixpkgs.nixlore.dev>
In-Reply-To: <233174@nixpkgs.nixlore.dev>
References: <233174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233174/commits/ec9e4dd188bd81da41c5800bb63445be525e1d69
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/jfrog-cli/default.nix | 16 +++++++++++-----
 1 file changed, 11 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/misc/jfrog-cli/default.nix b/pkgs/tools/misc/jfrog-cli/default.nix
index 15a6b412af24..f027508b4d8e 100644
--- a/pkgs/tools/misc/jfrog-cli/default.nix
+++ b/pkgs/tools/misc/jfrog-cli/default.nix
@@ -1,17 +1,22 @@
-{ buildGoModule, fetchFromGitHub, pkgs, lib }:
+{ lib
+, buildGoModule
+, fetchFromGitHub
+, pkgs
+}:
 
 buildGoModule rec {
   pname = "jfrog-cli";
   version = "2.37.3";
-  vendorHash = "sha256-W/Us8OTbaJismGkKashZoM1wkHXpHv/TxrwT86HaiU8=";
 
   src = fetchFromGitHub {
     owner = "jfrog";
     repo = "jfrog-cli";
-    rev = "v${version}";
-    sha256 = "sha256-ic6Q/1BJIYe/LajW389vL7Gaodz/EFLEGkZl6QSIvbo=";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-ic6Q/1BJIYe/LajW389vL7Gaodz/EFLEGkZl6QSIvbo=";
   };
 
+  vendorHash = "sha256-W/Us8OTbaJismGkKashZoM1wkHXpHv/TxrwT86HaiU8=";
+
   postInstall = ''
     # Name the output the same way as the original build script does
     mv $out/bin/jfrog-cli $out/bin/jf
@@ -23,8 +28,9 @@ buildGoModule rec {
   meta = with lib; {
     homepage = "https://github.com/jfrog/jfrog-cli";
     description = "Client for accessing to JFrog's Artifactory and Mission Control through their respective REST APIs";
+    changelog = "https://github.com/jfrog/jfrog-cli/releases/tag/v${version}";
     license = licenses.asl20;
     mainProgram = "jf";
-    maintainers = [ maintainers.detegr ];
+    maintainers = with maintainers; [ detegr ];
   };
 }
