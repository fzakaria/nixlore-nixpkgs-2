From: "Joe DeVivo" <joe@devivo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Remove `Contents/MacOS/` from shell script
Date: Tue, 03 Oct 2023 15:07:02 +0000
Message-ID: <258814.patch.02bd8686cdd0@nixpkgs.nixlore.dev>
In-Reply-To: <258814@nixpkgs.nixlore.dev>
References: <258814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258814/commits/02bd8686cdd0e3c9fbcc76b86abb808784fff23e
X-GitHub-Login: joedevivo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/jetbrains/darwin.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/jetbrains/darwin.nix b/pkgs/applications/editors/jetbrains/darwin.nix
index 15ca2578833d..747f03f55d5e 100644
--- a/pkgs/applications/editors/jetbrains/darwin.nix
+++ b/pkgs/applications/editors/jetbrains/darwin.nix
@@ -30,7 +30,7 @@ stdenvNoCC.mkDerivation {
     cp -Tr *.app "$APP_DIR"
     mkdir -p "$out/bin"
     cat << EOF > "$out/bin/${loname}"
-    open -na '$APP_DIR/Contents/MacOS/${loname}' --args "\$@"
+    open -na '$APP_DIR' --args "\$@"
     EOF
     chmod +x "$out/bin/${loname}"
     runHook postInstall
