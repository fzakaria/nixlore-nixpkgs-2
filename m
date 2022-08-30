From: "Nathanael Robbins" <nejrobbins@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tmcbeans: init at 1.4.0
Date: Tue, 30 Aug 2022 00:48:46 +0000
Message-ID: <188890.patch.3196a6d37e74@nixpkgs.nixlore.dev>
In-Reply-To: <188890@nixpkgs.nixlore.dev>
References: <188890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188890/commits/3196a6d37e74a3221756eed5c2a43435a098f878
X-GitHub-Login: robbins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/editors/tmcbeans/default.nix | 76 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 +
 2 files changed, 80 insertions(+)
 create mode 100644 pkgs/applications/editors/tmcbeans/default.nix

diff --git a/pkgs/applications/editors/tmcbeans/default.nix b/pkgs/applications/editors/tmcbeans/default.nix
new file mode 100644
index 000000000000..2065c6a5718b
--- /dev/null
+++ b/pkgs/applications/editors/tmcbeans/default.nix
@@ -0,0 +1,76 @@
+{ lib
+, stdenv
+, fetchurl
+, makeWrapper
+, makeDesktopItem
+, which
+, unzip
+, libicns
+, imagemagick
+, jdk
+, copyDesktopItems
+}:
+
+stdenv.mkDerivation rec {
+  pname = "tmcbeans";
+  version = "1.4.0";
+  src = fetchurl {
+    url = "https://download.mooc.fi/tmcbeans/installers/tmcbeans_${version}.zip";
+    hash = "sha512-kugZ7DAarbKK8RvOx7VYIpCwNhm3QVBlvqy+R7oeDDTT0LeDtHsWNIpIQSgT7t9MExfG1X9bqCqspJwYQxUG5g==";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    find -name \*.exe -exec rm -f {} \;
+
+    # Copy to installation directory
+    mkdir -pv $out/tmcbeans
+    cp -a . $out/tmcbeans
+
+    runHook postInstall
+  '';
+
+  postInstall = ''
+    mkdir -pv $out/bin
+    makeWrapper $out/tmcbeans/bin/tmcbeans $out/bin/tmcbeans \
+      --prefix PATH : ${lib.makeBinPath [ jdk  which ]} \
+      --prefix JAVA_HOME : ${jdk.home} \
+      --add-flags "-J-Dawt.useSystemAAFontSettings=on" \
+      --add-flags "-J-Dswing.aatext=true"
+
+    # Extract pngs from the Apple icon image and create
+    # the missing ones from the 1024x1024 image.
+    icns2png --extract $out/tmcbeans/nb/tmcbeans.icns
+    for size in 16 24 32 48 64 128 256 512 1024; do
+      mkdir -pv $out/share/icons/hicolor/"$size"x"$size"/apps
+      if [ -e tmcbeans_"$size"x"$size"x32.png ]
+      then
+        mv tmcbeans_"$size"x"$size"x32.png $out/share/icons/hicolor/"$size"x"$size"/apps/tmcbeans.png
+      else
+        convert -resize "$size"x"$size" $out/tmcbeans/nb/tmcbeans.png $out/share/icons/hicolor/"$size"x"$size"/apps/tmcbeans.png
+      fi
+    done;
+  '';
+
+  nativeBuildInputs = [ makeWrapper unzip copyDesktopItems ];
+  buildInputs = [ libicns imagemagick ];
+
+  desktopItems = [ (makeDesktopItem {
+    name = "tmcbeans";
+    exec = "tmcbeans";
+    comment = "Apache Netbeans IDE with TMC integration";
+    desktopName = "TMCBeans";
+    genericName = "Integrated Development Environment";
+    categories = [ "Development" ];
+    icon = "tmcbeans";
+  }) ];
+
+  meta = with lib; {
+    description = "A customized version of the Netbeans IDE for Java, C, C++ and PHP with the Test My Code system installed";
+    homepage = "https://www.mooc.fi";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ robbins ];
+    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cd67e676fbb7..61169cae53b8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5888,6 +5888,10 @@ with pkgs;
 
   timeline = callPackage ../applications/office/timeline { };
 
+  tmcbeans = callPackage ../applications/editors/tmcbeans {
+    jdk = jdk11;
+  };
+
   tsm-client = callPackage ../tools/backup/tsm-client { };
   tsm-client-withGui = callPackage ../tools/backup/tsm-client { enableGui = true; };
 
