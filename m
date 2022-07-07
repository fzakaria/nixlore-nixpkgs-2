From: "Daniil Iaitskov" <daniil.iaitskov@soostone.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rapid-photo-downloader: 0.9.18 -> 0.9.33
Date: Thu, 07 Jul 2022 18:58:45 +0000
Message-ID: <180566.patch.cf7c0e80e393@nixpkgs.nixlore.dev>
In-Reply-To: <180566@nixpkgs.nixlore.dev>
References: <180566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180566/commits/cf7c0e80e39336d1540c8b633c40e00fff678b2a
X-GitHub-Login: yaitskov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it fixes int to float auto conversion.
---
 .../graphics/rapid-photo-downloader/default.nix            | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/graphics/rapid-photo-downloader/default.nix b/pkgs/applications/graphics/rapid-photo-downloader/default.nix
index f9120ca0ee48..96986adaa2af 100644
--- a/pkgs/applications/graphics/rapid-photo-downloader/default.nix
+++ b/pkgs/applications/graphics/rapid-photo-downloader/default.nix
@@ -6,11 +6,11 @@
 
 mkDerivationWith python3Packages.buildPythonApplication rec {
   pname = "rapid-photo-downloader";
-  version = "0.9.18";
+  version = "0.9.33";
 
   src = fetchurl {
     url = "https://launchpad.net/rapid/pyqt/${version}/+download/${pname}-${version}.tar.gz";
-    sha256 = "15p7sssg6vmqbm5xnc4j5dr89d7gl7y5qyq44a240yl5aqkjnybw";
+    sha256 = "1hhcv8v1k8xl9c5mbfs41bznqz4i3f6asim2dklvmi7q6ngmrqsp";
   };
 
   # Disable version check and fix install tests
@@ -47,6 +47,8 @@ mkDerivationWith python3Packages.buildPythonApplication rec {
   ];
 
   propagatedBuildInputs = with python3Packages; [
+    babel
+    packaging
     pyqt5
     pygobject3
     gphoto2
@@ -64,6 +66,7 @@ mkDerivationWith python3Packages.buildPythonApplication rec {
     requests
     colorlog
     pyprind
+    show-in-file-manager
     tenacity
   ];
 
