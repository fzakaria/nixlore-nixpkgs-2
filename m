From: "fricklerhandwerk" <valentin@fricklerhandwerk.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] update to 0.3.1
Date: Wed, 06 Apr 2022 08:25:34 +0000
Message-ID: <167497.patch.fe1ef16ea981@nixpkgs.nixlore.dev>
In-Reply-To: <167497@nixpkgs.nixlore.dev>
References: <167497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167497/commits/fe1ef16ea9814ddf2e8b54dadbd4997d09e6f902
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/backup/sigtop/default.nix | 16 +++++++---------
 1 file changed, 7 insertions(+), 9 deletions(-)

diff --git a/pkgs/tools/backup/sigtop/default.nix b/pkgs/tools/backup/sigtop/default.nix
index 010f2a82b032..f7aae8165ef5 100644
--- a/pkgs/tools/backup/sigtop/default.nix
+++ b/pkgs/tools/backup/sigtop/default.nix
@@ -1,20 +1,17 @@
-{ stdenv, lib, fetchFromGitHub, openssl, pkg-config }:
+{ lib, buildGoModule, fetchFromGitHub }:
 
-stdenv.mkDerivation {
+buildGoModule rec {
   name = "sigtop";
-  version = "unstable-2022-05-27";
+  version = "0.3.1";
 
   src = fetchFromGitHub {
     owner = "tbvdm";
     repo = "sigtop";
-    # `portable` branch
-    rev = "945c5844d25e2b130809334cbc8f3fa1cd85aaf9";
-    sha256 = "sha256-6Ifs8fsNpE3AstNt3Elyy908sQ4JzE1H8DbUeWhGnLE=";
+    rev = "v${version}";
+    sha256 = "sha256-U+S+VXRkedq2LkO9Fw/AfNS97GvFEfjD8dq/VMlBOv4=";
   };
 
-  nativeBuildInputs = [ pkg-config ];
-
-  buildInputs = [ openssl ];
+  vendorHash = "sha256-xrJ/KLM/f/HVPL4MJzRc1xDlO4e+Iu2lcPG4GnjFRBo=";
 
   makeFlags = [
     "PREFIX=\${out}"
@@ -23,6 +20,7 @@ stdenv.mkDerivation {
   meta = with lib; {
     description = "Utility to export messages, attachments and other data from Signal Desktop";
     license = licenses.isc;
+    platforms = platforms.darwin;
     maintainers = with maintainers; [ fricklerhandwerk ];
   };
 }
