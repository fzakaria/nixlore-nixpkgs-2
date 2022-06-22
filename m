From: "Florian Franzen" <Florian.Franzen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] segger-jlink: Move license assert
Date: Wed, 22 Jun 2022 17:11:26 +0000
Message-ID: <178603.patch.6ec3f343078c@nixpkgs.nixlore.dev>
In-Reply-To: <178603@nixpkgs.nixlore.dev>
References: <178603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178603/commits/6ec3f343078c0b3395ba0750038ab67bb1c2004a
X-GitHub-Login: StarGate01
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
