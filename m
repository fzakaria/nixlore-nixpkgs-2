From: "Florian Franzen" <Florian.Franzen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] segger-jlink: Move license assert
Date: Mon, 03 May 2021 16:05:36 +0000
Message-ID: <121601.patch.565445ecb7c0@nixpkgs.nixlore.dev>
In-Reply-To: <121601@nixpkgs.nixlore.dev>
References: <121601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121601/commits/565445ecb7c0c0ac5adfdb197ed2eea163ed45b1
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/tools/misc/segger-jlink/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/misc/segger-jlink/default.nix b/pkgs/development/tools/misc/segger-jlink/default.nix
index 8c039e5d0745..9f01fcea97c4 100755
--- a/pkgs/development/tools/misc/segger-jlink/default.nix
+++ b/pkgs/development/tools/misc/segger-jlink/default.nix
@@ -36,7 +36,7 @@ let
 
   url = "https://www.segger.com/downloads/jlink/JLink_Linux_V${version}_${platform.name}.tgz";
 
-  throwLicense = throw ''
+  assert !acceptLicense -> throw ''
     Use of the "SEGGER JLink Software and Documentation pack" requires the
     acceptance of the following licenses:
 
@@ -63,7 +63,7 @@ in stdenv.mkDerivation {
   pname = "segger-jlink";
   inherit version;
 
-  src = assert !acceptLicense -> throwLicense; fetchurl {
+  src = fetchurl {
     inherit url;
     inherit (platform) sha256;
     curlOpts = "--data accept_license_agreement=accepted";
