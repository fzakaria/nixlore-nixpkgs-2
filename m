From: "Joe DeVivo" <joe.devivo@ditto.live>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Fixed `rustrover` script
Date: Tue, 03 Oct 2023 15:07:01 +0000
Message-ID: <258814.patch.b9ae75b9a5ec@nixpkgs.nixlore.dev>
In-Reply-To: <258814@nixpkgs.nixlore.dev>
References: <258814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258814/commits/b9ae75b9a5ec4827bc1233641a89a87f10055fc5
X-GitHub-Login: joedevivo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/jetbrains/darwin.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/jetbrains/darwin.nix b/pkgs/applications/editors/jetbrains/darwin.nix
index 8f743735be8c..15ca2578833d 100644
--- a/pkgs/applications/editors/jetbrains/darwin.nix
+++ b/pkgs/applications/editors/jetbrains/darwin.nix
@@ -25,12 +25,12 @@ stdenvNoCC.mkDerivation {
   dontFixup = true;
   installPhase = ''
     runHook preInstall
-    APP_DIR="$out/Applications/"
+    APP_DIR="$out/Applications/${product}.app"
     mkdir -p "$APP_DIR"
-    cp -r *.app "$APP_DIR"
+    cp -Tr *.app "$APP_DIR"
     mkdir -p "$out/bin"
     cat << EOF > "$out/bin/${loname}"
-    open -na '$APP_DIR' --args "\$@"
+    open -na '$APP_DIR/Contents/MacOS/${loname}' --args "\$@"
     EOF
     chmod +x "$out/bin/${loname}"
     runHook postInstall
