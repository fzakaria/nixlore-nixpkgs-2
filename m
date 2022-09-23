From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@sap.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] openjpeg: add poppler to passthru.tests
Date: Fri, 23 Sep 2022 16:28:28 +0000
Message-ID: <192644.patch.fb4ee289d0d0@nixpkgs.nixlore.dev>
In-Reply-To: <192644@nixpkgs.nixlore.dev>
References: <192644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192644/commits/fb4ee289d0d087cd080257ff21823ac402f43fb0
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/openjpeg/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/libraries/openjpeg/default.nix b/pkgs/development/libraries/openjpeg/default.nix
index 431e758b0cc1..05ab1e529e2c 100644
--- a/pkgs/development/libraries/openjpeg/default.nix
+++ b/pkgs/development/libraries/openjpeg/default.nix
@@ -67,6 +67,9 @@ stdenv.mkDerivation rec {
 
   passthru = {
     incDir = "openjpeg-${lib.versions.majorMinor version}";
+    tests = {
+      inherit poppler;
+    };
   };
 
   meta = with lib; {
