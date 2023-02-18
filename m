From: "a0x77ry" <a0x77ry@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix installPhase
Date: Sat, 18 Feb 2023 15:52:17 +0000
Message-ID: <216977.patch.e3e351ccb5be@nixpkgs.nixlore.dev>
In-Reply-To: <216977@nixpkgs.nixlore.dev>
References: <216977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216977/commits/e3e351ccb5be82d57440c583481e4895d4ef294d
X-GitHub-Login: a0x77ry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~ doesn't expand correctly with the result of overwriting config.xml every time the program starts, thus not being able to save an changes in options.
---
 pkgs/tools/networking/zap/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/zap/default.nix b/pkgs/tools/networking/zap/default.nix
index 8fdf8a38f317..6833cc8d2be6 100644
--- a/pkgs/tools/networking/zap/default.nix
+++ b/pkgs/tools/networking/zap/default.nix
@@ -23,7 +23,7 @@ stdenv.mkDerivation rec {
     #!${runtimeShell}
     export PATH="${lib.makeBinPath [ jre ]}:\$PATH"
     export JAVA_HOME='${jre}'
-    if ! [ -f "~/.ZAP/config.xml" ];then
+    if ! [ -f "\$HOME/.ZAP/config.xml" ];then
       mkdir -p "\$HOME/.ZAP"
       head -n 2 $out/share/${pname}/xml/config.xml > "\$HOME/.ZAP/config.xml"
       echo "<version>${version_tag}</version>" >> "\$HOME/.ZAP/config.xml"
