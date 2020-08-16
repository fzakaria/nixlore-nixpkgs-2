From: "nyanloutre" <paul@nyanlout.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] vr-video-player: buildInputs -> nativeBuildInputs
Date: Sun, 16 Aug 2020 22:55:00 +0000
Message-ID: <95627.patch.4f4acd353bf2@nixpkgs.nixlore.dev>
In-Reply-To: <95627@nixpkgs.nixlore.dev>
References: <95627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95627/commits/4f4acd353bf23fde24647a8f9a7e1929fcf2b81f
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/vr-video-player/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/video/vr-video-player/default.nix b/pkgs/applications/video/vr-video-player/default.nix
index 079334f94204..e587dad154f3 100644
--- a/pkgs/applications/video/vr-video-player/default.nix
+++ b/pkgs/applications/video/vr-video-player/default.nix
@@ -11,7 +11,7 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-gkpncA/r/Vw/OZrqBWxyJw1y96OhTGVgtcj0+g0dTCc=";
   };
 
-  buildInputs = [
+  nativeBuildInputs = [
     gcc
     pkg-config
     glm
@@ -21,10 +21,9 @@ stdenv.mkDerivation rec {
     xorg.libXcomposite
     xorg.libXfixes
     openvr
+    makeWrapper
   ];
 
-  nativeBuildInputs = [ makeWrapper ];
-
   buildPhase = ''
     substituteInPlace src/main.cpp \
       --replace "config/hellovr_actions.json" "$out/config/hellovr_actions.json"
