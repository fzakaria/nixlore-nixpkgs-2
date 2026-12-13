From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] raspberrypi-eeprom: enable strictDeps and structuredAttrs
Date: Sun, 13 Dec 2026 09:59:52 +0000
Message-ID: <601765.patch.e827af486422@nixpkgs.nixlore.dev>
In-Reply-To: <601765@nixpkgs.nixlore.dev>
References: <601765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601765/commits/e827af48642263906b355bb7095caac0323a1372
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/raspberrypi-eeprom/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ra/raspberrypi-eeprom/package.nix b/pkgs/by-name/ra/raspberrypi-eeprom/package.nix
index a170e9bbedbf..51f5b9ce90c3 100644
--- a/pkgs/by-name/ra/raspberrypi-eeprom/package.nix
+++ b/pkgs/by-name/ra/raspberrypi-eeprom/package.nix
@@ -2,6 +2,7 @@
   stdenvNoCC,
   lib,
   fetchFromGitHub,
+  bashNonInteractive,
   makeWrapper,
   python3,
   binutils-unwrapped,
@@ -23,7 +24,13 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     hash = "sha256-ZxOZRNi9zYQA/zbM1i8qphl3PkucDvwoMwHfgsBEwTk=";
   };
 
-  buildInputs = [ python3 ];
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  buildInputs = [
+    bashNonInteractive # Shebangs of rpi-eeprom-update and rpi-eeprom-digest
+    python3
+  ];
   nativeBuildInputs = [ makeWrapper ];
 
   postPatch = ''
