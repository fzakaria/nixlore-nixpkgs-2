From: "Jakub Darul" <JakDar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] zap: fix wrapper overriding modified config
Date: Fri, 18 Mar 2022 21:21:37 +0000
Message-ID: <164777.patch.c66ac3722698@nixpkgs.nixlore.dev>
In-Reply-To: <164777@nixpkgs.nixlore.dev>
References: <164777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164777/commits/c66ac3722698fdac1946004463c9d4c5e30bf8a4
X-GitHub-Login: JakDar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tilde (`~`) does not expands in quotes, so right now `[ -f "~/.ZAP/config.xml ]` always yields false thus overriding user's config file.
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
