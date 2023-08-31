From: "Knarkzel" <85593302+knarkzel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] Update default.nix
Date: Thu, 31 Aug 2023 19:31:58 +0000
Message-ID: <252627.patch.bd0b8192960b@nixpkgs.nixlore.dev>
In-Reply-To: <252627@nixpkgs.nixlore.dev>
References: <252627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252627/commits/bd0b8192960b7a2ff33b0f25d3847f9f9cd7d6ab
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/dorion/default.nix      | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/dorion/default.nix b/pkgs/applications/networking/instant-messengers/dorion/default.nix
index b33039dad5128..5c316c25542a0 100644
--- a/pkgs/applications/networking/instant-messengers/dorion/default.nix
+++ b/pkgs/applications/networking/instant-messengers/dorion/default.nix
@@ -3,7 +3,9 @@
 , dpkg
 , fetchurl
 , autoPatchelfHook
+, wrapGAppsHook
 , webkitgtk
+, glib-networking
 , libappindicator
 , libayatana-appindicator
 }:
@@ -14,18 +16,20 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "https://github.com/SpikeHD/Dorion/releases/download/v${version}/dorion_${version}_amd64.deb";
-    sha256 = "sha256-RKqu+aNLCbjH+802PCboiayYqGlTTOJDjzHaAMyIbj8=";
+    sha256 = "sha256-IYqJ5mz+XGHf4GVSW2Mq/z8xWLs4Y4KRWZ6fAtIg2tk=";
   };
 
-  runtimeDependencies = [ libappindicator libayatana-appindicator ];
+  runtimeDependencies = [ libappindicator libayatana-appindicator glib-networking ];
 
   nativeBuildInputs = [
     dpkg
+    wrapGAppsHook
     autoPatchelfHook
   ];
 
   buildInputs = [
     webkitgtk
+    glib-networking
   ];
 
   unpackCmd = "dpkg-deb -x $curSrc source";
