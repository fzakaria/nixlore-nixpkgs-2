From: "OPNA2608" <christoph.neidahl@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] lomiri.lomiri-url-dispatcher: Apply review feedback
Date: Fri, 06 Oct 2023 13:14:20 +0000
Message-ID: <259377.patch.4543955e7aff@nixpkgs.nixlore.dev>
In-Reply-To: <259377@nixpkgs.nixlore.dev>
References: <259377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259377/commits/4543955e7aff7386dd68f16a096c8ee1cf37073e
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../lomiri/services/lomiri-url-dispatcher/default.nix       | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/lomiri/services/lomiri-url-dispatcher/default.nix b/pkgs/desktops/lomiri/services/lomiri-url-dispatcher/default.nix
index 876bd142ef00..9bd5d1f35852 100644
--- a/pkgs/desktops/lomiri/services/lomiri-url-dispatcher/default.nix
+++ b/pkgs/desktops/lomiri/services/lomiri-url-dispatcher/default.nix
@@ -22,6 +22,7 @@
 , qtbase
 , qtdeclarative
 , qtwayland
+, runtimeShell
 , sqlite
 , systemd
 , wrapQtAppsHook
@@ -123,11 +124,12 @@ stdenv.mkDerivation (finalAttrs: {
     guiExec=$(grep 'Exec=' $out/share/applications/lomiri-url-dispatcher-gui.desktop | cut -d'=' -f2-)
 
     cat <<EOF >$guiScript
-    #!/bin/sh
+    #!${runtimeShell}
     $guiExec
     EOF
     chmod +x $guiScript
-    sed -i $out/share/applications/lomiri-url-dispatcher-gui.desktop -e "s@Exec=$guiExec@Exec=$guiScript@"
+    substituteInPlace $out/share/applications/lomiri-url-dispatcher-gui.desktop \
+      --replace "Exec=$guiExec" "Exec=$guiScript"
 
     # Calls qmlscene from PATH, needs Qt plugins & QML components
     qtWrapperArgs+=(
