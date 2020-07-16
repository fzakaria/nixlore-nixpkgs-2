From: "Xavier Zwirtz" <me@xavierzwirtz.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] azuredatastudio: add .desktop file
Date: Thu, 16 Jul 2020 18:50:30 +0000
Message-ID: <93292.patch.b93241d40864@nixpkgs.nixlore.dev>
In-Reply-To: <93292@nixpkgs.nixlore.dev>
References: <93292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93292/commits/b93241d408643f63e763ab69864c1fcb244270c8
X-GitHub-Login: xavierzwirtz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../azuredatastudio/azuredatastudio.desktop    | 18 ++++++++++++++++++
 .../misc/azuredatastudio/default.nix           |  4 ++++
 2 files changed, 22 insertions(+)
 create mode 100644 pkgs/applications/misc/azuredatastudio/azuredatastudio.desktop

diff --git a/pkgs/applications/misc/azuredatastudio/azuredatastudio.desktop b/pkgs/applications/misc/azuredatastudio/azuredatastudio.desktop
new file mode 100644
index 000000000000..ebea9886cb02
--- /dev/null
+++ b/pkgs/applications/misc/azuredatastudio/azuredatastudio.desktop
@@ -0,0 +1,18 @@
+[Desktop Entry]
+Name=Azure Data Studio
+Comment=Data Management Tool that enables you to work with SQL Server, Azure SQL DB and SQL DW from Windows, macOS and Linux.
+GenericName=Text Editor
+Exec=@out@/bin/azuredatastudio --unity-launch %F
+Icon=azuredatastudio
+Type=Application
+StartupNotify=false
+StartupWMClass=azuredatastudio
+Categories=Utility;TextEditor;Development;IDE;
+MimeType=text/plain;
+Actions=new-empty-window;
+Keywords=azuredatastudio;
+
+[Desktop Action new-empty-window]
+Name=New Empty Window
+Exec=@out/bin/azuredatastudio --no-sandbox --new-window %F
+Icon=azuredatastudio
\ No newline at end of file
diff --git a/pkgs/applications/misc/azuredatastudio/default.nix b/pkgs/applications/misc/azuredatastudio/default.nix
index 9ac6f1381b86..ed515e1c6d8a 100644
--- a/pkgs/applications/misc/azuredatastudio/default.nix
+++ b/pkgs/applications/misc/azuredatastudio/default.nix
@@ -104,6 +104,10 @@ stdenv.mkDerivation rec {
       ${targetPath}/bin/${edition} \
       $out/bin/azuredatastudio \
       --set LD_LIBRARY_PATH ${rpath}
+    mkdir -p $out/share/applications
+    ${stdenv.lib.concatStrings (map (name: ''
+      substitute ${./. + "/${name}.desktop"} $out/share/applications/${name}.desktop --subst-var out
+    '') [ "azuredatastudio" ])}
   '';
 
   meta = {
