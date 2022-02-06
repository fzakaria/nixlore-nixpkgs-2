From: "AndersonTorres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kermit: 3.5 -> 3.7
Date: Sun, 06 Feb 2022 01:08:56 +0000
Message-ID: <158312.patch.0846c455ef4a@nixpkgs.nixlore.dev>
In-Reply-To: <158312@nixpkgs.nixlore.dev>
References: <158312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158312/commits/0846c455ef4a17067eec5b0e960fdfeca661444f
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now with manpage and desktop files!
---
 .../terminal-emulators/kermit-terminal/default.nix  | 13 ++-----------
 1 file changed, 2 insertions(+), 11 deletions(-)

diff --git a/pkgs/applications/terminal-emulators/kermit-terminal/default.nix b/pkgs/applications/terminal-emulators/kermit-terminal/default.nix
index c9672389d3cc..8a5a78564149 100644
--- a/pkgs/applications/terminal-emulators/kermit-terminal/default.nix
+++ b/pkgs/applications/terminal-emulators/kermit-terminal/default.nix
@@ -1,7 +1,6 @@
 { lib
 , stdenv
 , fetchFromGitHub
-, fetchpatch
 , cmake
 , gtk3
 , pcre
@@ -11,24 +10,16 @@
 
 stdenv.mkDerivation rec {
   pname = "kermit";
-  version = "3.5";
+  version = "3.7";
 
   src = fetchFromGitHub {
     name = "${pname}-${version}-src";
     owner = "orhun";
     repo = pname;
     rev = version;
-    hash = "sha256-bdy2iPUV3flZrf4otuw40Xn1t/82H7ayjr7yzHLPo74=";
+    hash = "sha256-O5jpiQ+aaOTPst4/Z+H5e7ylA8CNBevqNoH50p4uEA4=";
   };
 
-  patches = [
-    # Manpage installation. Remove it when next release arrives
-    (fetchpatch {
-      url = "https://patch-diff.githubusercontent.com/raw/orhun/kermit/pull/21.patch";
-      hash = "sha256-mcsKQNEPgJOWFmOxKii2en2CwpUbT6tO2/YAlRSUL2A=";
-    })
-  ];
-
   nativeBuildInputs = [
     cmake
     pkg-config
