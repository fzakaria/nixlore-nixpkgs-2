From: "Mostly Void" <7rat13@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tridactyl-native: init new Nim rewrite at 0.3.6
Date: Wed, 27 Apr 2022 12:58:26 +0000
Message-ID: <170619.patch.25f1170a449d@nixpkgs.nixlore.dev>
In-Reply-To: <170619@nixpkgs.nixlore.dev>
References: <170619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170619/commits/25f1170a449d61b7b12f7b4b766f009c740806bb
X-GitHub-Login: dit7ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/tridactyl-native/default.nix   | 43 ++++++-------------
 1 file changed, 14 insertions(+), 29 deletions(-)

diff --git a/pkgs/tools/networking/tridactyl-native/default.nix b/pkgs/tools/networking/tridactyl-native/default.nix
index ce7325975fb3..6c21ff1490e0 100644
--- a/pkgs/tools/networking/tridactyl-native/default.nix
+++ b/pkgs/tools/networking/tridactyl-native/default.nix
@@ -1,44 +1,29 @@
-{ lib, stdenv
-, fetchFromGitHub
-, python3
-}:
+{ lib, nimPackages, fetchFromGitHub }:
 
-stdenv.mkDerivation rec {
-  pname = "tridactyl-native";
-  # this is actually the version of tridactyl itself; the native messenger will
-  # probably not change with every tridactyl version
-  version = "1.20.4";
+nimPackages.buildNimPackage rec {
+  pname = "tridactly-native";
+  version = "0.3.6";
 
   src = fetchFromGitHub {
     owner = "tridactyl";
-    repo = "tridactyl";
-    rev = version;
-    sha256 = "sha256-BjjRB9VadQ/MSwNK2QLbcTDoRs6Ua+5MONHtmfq4xz0=";
+    repo = "native_messenger";
+    rev = "5cc315da79a1caa8fd5b27b192377d8824a311c1";
+    sha256 = "sha256-9IyVDJgdZleeNltD1b4PfqxeWAtFsPHtmq1ZC5Z0O9k=";
   };
-  sourceRoot = "source/native";
-
-  nativeBuildInputs = [
-    python3.pkgs.wrapPython
-  ];
-
-  buildPhase = ''
-    sed -i -e "s|REPLACE_ME_WITH_SED|$out/share/tridactyl/native_main.py|" "tridactyl.json"
-  '';
+  buildInputs = with nimPackages; [ tempfile ];
 
   installPhase = ''
     mkdir -p "$out/lib/mozilla/native-messaging-hosts"
+    sed -i -e "s|REPLACE_ME_WITH_SED|$out/bin/native_main|" "tridactyl.json"
     cp tridactyl.json "$out/lib/mozilla/native-messaging-hosts/"
-
-    mkdir -p "$out/share/tridactyl"
-    cp native_main.py "$out/share/tridactyl"
-    wrapPythonProgramsIn "$out/share/tridactyl"
   '';
 
   meta = with lib; {
-    description = "Tridactyl native messaging host application";
-    homepage = "https://github.com/tridactyl/tridactyl";
-    license = licenses.asl20;
+    description =
+      "Native messenger for Tridactyl, a vim-like Firefox webextension";
+    homepage = "https://github.com/tridactyl/native_messenger";
+    license = licenses.bsd2;
     platforms = platforms.all;
-    maintainers = with maintainers; [ timokau ];
+    maintainers = with maintainers; [ timokau dit7ya ];
   };
 }
