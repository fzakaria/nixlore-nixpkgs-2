From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] notejot: 3.4.9 -> 3.5.1
Date: Wed, 20 Apr 2022 03:33:16 +0000
Message-ID: <169392.patch.2272244c04d2@nixpkgs.nixlore.dev>
In-Reply-To: <169392@nixpkgs.nixlore.dev>
References: <169392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169392/commits/2272244c04d264272cd36d0e848620a15e61c0ae
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/notejot/default.nix | 15 ++++-----------
 1 file changed, 4 insertions(+), 11 deletions(-)

diff --git a/pkgs/applications/misc/notejot/default.nix b/pkgs/applications/misc/notejot/default.nix
index deda8b07f475..24877241f91e 100644
--- a/pkgs/applications/misc/notejot/default.nix
+++ b/pkgs/applications/misc/notejot/default.nix
@@ -2,52 +2,45 @@
 , stdenv
 , fetchFromGitHub
 , gtk4
-, hicolor-icon-theme
 , json-glib
 , libadwaita
 , libgee
+, desktop-file-utils
 , meson
 , ninja
 , nix-update-script
 , pkg-config
-, python3
 , vala
 , wrapGAppsHook4
 }:
 
 stdenv.mkDerivation rec {
   pname = "notejot";
-  version = "3.4.9";
+  version = "3.5.1";
 
   src = fetchFromGitHub {
     owner = "lainsce";
     repo = pname;
     rev = version;
-    hash = "sha256-42k9CAnXAb7Ic580SIa95MDCkCWtso1F+0eD69HX8WI=";
+    hash = "sha256-p5F0OITgfZyvHwndI5r5BE524+nft7A2XfR3BJZFamU=";
   };
 
   nativeBuildInputs = [
+    desktop-file-utils
     meson
     ninja
     pkg-config
-    python3
     vala
     wrapGAppsHook4
   ];
 
   buildInputs = [
     gtk4
-    hicolor-icon-theme
     json-glib
     libadwaita
     libgee
   ];
 
-  postPatch = ''
-    chmod +x build-aux/post_install.py
-    patchShebangs build-aux/post_install.py
-  '';
-
   passthru.updateScript = nix-update-script {
     attrPath = pname;
   };
