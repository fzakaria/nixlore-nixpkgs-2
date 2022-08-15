From: "Luis-Hebendanz" <luis.nixos@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] fluffychat: 1.2.0 -> 1.6.1
Date: Mon, 15 Aug 2022 19:30:00 +0000
Message-ID: <186839.patch.83a02f4c30ff@nixpkgs.nixlore.dev>
In-Reply-To: <186839@nixpkgs.nixlore.dev>
References: <186839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186839/commits/83a02f4c30ffd48c670bd6b5a440ed60a445658b
X-GitHub-Login: Qubasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../instant-messengers/fluffychat/default.nix | 20 ++++++++++++++++---
 1 file changed, 17 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/fluffychat/default.nix b/pkgs/applications/networking/instant-messengers/fluffychat/default.nix
index d50e7118cc18..6125b6c07289 100644
--- a/pkgs/applications/networking/instant-messengers/fluffychat/default.nix
+++ b/pkgs/applications/networking/instant-messengers/fluffychat/default.nix
@@ -3,20 +3,26 @@
 , flutter
 , olm
 , imagemagick
+, jack2
+, alsa-lib
+, libpulseaudio
+, fribidi
+, libgcrypt
+, libgpg-error
 , makeDesktopItem
 }:
 
 flutter.mkFlutterApp rec {
   pname = "fluffychat";
-  version = "1.2.0";
+  version = "1.6.1";
 
-  vendorHash = "sha256-co+bnsVIyg42JpM9FimfGEjrd6A99GlBeow1Dgv7NBI=";
+  vendorHash = "sha256-SelMRETFYZgTStV90gRoKhazu1NPbcSMO9mYebSQskQ=";
 
   src = fetchFromGitLab {
     owner = "famedly";
     repo = "fluffychat";
     rev = "v${version}";
-    hash = "sha256-PJH3jMQc6u9R6Snn+9rNN8t+8kt6l3Xt7zKPbpqj13E=";
+    hash = "sha256-aBhhGyzNgwCWQ+zLanFJpQ2ibR+qI+ETRTWL0TzNHT4=";
   };
 
   desktopItem = makeDesktopItem {
@@ -30,8 +36,16 @@ flutter.mkFlutterApp rec {
 
   buildInputs = [
     olm
+    jack2
+    alsa-lib
+    libpulseaudio
+    fribidi
+    libgcrypt
+    libgpg-error
   ];
 
+  NIX_CFLAGS_COMPILE = "-I${fribidi}/include/fribidi";
+
   nativeBuildInputs = [
     imagemagick
   ];
