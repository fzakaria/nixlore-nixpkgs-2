From: "Yarny0" <41838844+Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] tvbrowser: use upstream wrapper script
Date: Sun, 15 Jan 2023 12:43:43 +0000
Message-ID: <210902.patch.62c02911b982@nixpkgs.nixlore.dev>
In-Reply-To: <210902@nixpkgs.nixlore.dev>
References: <210902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210902/commits/62c02911b982f7341ae280f3378cda17b8655d17
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/tvbrowser/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/misc/tvbrowser/default.nix b/pkgs/applications/misc/tvbrowser/default.nix
index a4c193e67a93..18e06a42e573 100644
--- a/pkgs/applications/misc/tvbrowser/default.nix
+++ b/pkgs/applications/misc/tvbrowser/default.nix
@@ -42,7 +42,6 @@ stdenv.mkDerivation rec {
 
     mkdir -p $out/share/${pname}
     cp -R runtime/tvbrowser_linux/* $out/share/${pname}
-    rm $out/share/${pname}/${pname}.sh
 
     mkdir -p $out/share/applications
     mv -t $out/share/applications $out/share/${pname}/${pname}.desktop
@@ -56,9 +55,12 @@ stdenv.mkDerivation rec {
     done
 
     mkdir -p $out/bin
-    makeWrapper ${jdk}/bin/java $out/bin/${pname}  \
-      --add-flags "--module-path=lib:${pname}.jar -m ${pname}/tvbrowser.TVBrowser"  \
-      --chdir "$out/share/${pname}"
+    makeWrapper  \
+        $out/share/${pname}/${pname}.sh  \
+        $out/bin/${pname}  \
+        --prefix PATH : ${jdk}/bin  \
+        --prefix XDG_DATA_DIRS : $out/share  \
+        --set PROGRAM_DIR $out/share/${pname}
 
     runHook postInstall
   '';
