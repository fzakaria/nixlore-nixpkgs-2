From: "madonius" <info@madoni.us>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] burpsuite: 2021.12.1 -> 2022.03.04
Date: Tue, 12 Apr 2022 21:57:52 +0000
Message-ID: <168414.patch.9ac4b977ac94@nixpkgs.nixlore.dev>
In-Reply-To: <168414@nixpkgs.nixlore.dev>
References: <168414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168414/commits/9ac4b977ac94bd6356e0a80b0f25c57c07cfa6e0
X-GitHub-Login: madonius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://portswigger.net/burp/releases
---
 pkgs/tools/networking/burpsuite/community.nix | 50 +++++++++++++++++++
 pkgs/tools/networking/burpsuite/default.nix   | 50 -------------------
 2 files changed, 50 insertions(+), 50 deletions(-)
 create mode 100644 pkgs/tools/networking/burpsuite/community.nix
 delete mode 100644 pkgs/tools/networking/burpsuite/default.nix

diff --git a/pkgs/tools/networking/burpsuite/community.nix b/pkgs/tools/networking/burpsuite/community.nix
new file mode 100644
index 000000000000..f75f5eae6132
--- /dev/null
+++ b/pkgs/tools/networking/burpsuite/community.nix
@@ -0,0 +1,50 @@
+{ lib, stdenv, fetchurl, openjdk, runtimeShell, unzip, chromium }:
+
+stdenv.mkDerivation rec {
+  pname = "burpsuite";
+  version = "2022.3.4";
+
+  src = fetchurl {
+    name = "burpsuite.jar";
+    urls = [
+      "https://portswigger-cdn.net/burp/releases/download?product=community&version=${version}&type=Jar"
+      "https://web.archive.org/web/https://portswigger-cdn.net/burp/releases/download?product=community&version=${version}&type=Jar"
+    ];
+    sha256 = "1mjfsg6dhiac9i7nicz34x8a5181jpyl7c8sdfk3y1291g7h202y";
+  };
+
+  dontUnpack = true;
+  dontBuild = true;
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin
+    echo '#!${runtimeShell}
+    eval "$(${unzip}/bin/unzip -p ${src} chromium.properties)"
+    mkdir -p "$HOME/.BurpSuite/burpbrowser/$linux64"
+    ln -sf "${chromium}/bin/chromium" "$HOME/.BurpSuite/burpbrowser/$linux64/chrome"
+    exec ${openjdk}/bin/java --illegal-access=permit -jar ${src} "$@"' > $out/bin/burpsuite
+    chmod +x $out/bin/burpsuite
+
+    runHook postInstall
+  '';
+
+  preferLocalBuild = true;
+
+  meta = with lib; {
+    description = "An integrated platform for performing security testing of web applications";
+    longDescription = ''
+      Burp Suite is an integrated platform for performing security testing of web applications.
+      Its various tools work seamlessly together to support the entire testing process, from
+      initial mapping and analysis of an application's attack surface, through to finding and
+      exploiting security vulnerabilities.
+    '';
+    homepage = "https://portswigger.net/burp/";
+    downloadPage = "https://portswigger.net/burp/freedownload";
+    sourceProvenance = with sourceTypes; [ binaryBytecode ];
+    license = licenses.unfree;
+    platforms = openjdk.meta.platforms;
+    hydraPlatforms = [];
+    maintainers = with maintainers; [ madonius ];
+  };
+}
diff --git a/pkgs/tools/networking/burpsuite/default.nix b/pkgs/tools/networking/burpsuite/default.nix
deleted file mode 100644
index 846c966d00c4..000000000000
--- a/pkgs/tools/networking/burpsuite/default.nix
+++ /dev/null
@@ -1,50 +0,0 @@
-{ lib, stdenv, fetchurl, jdk11, runtimeShell, unzip, chromium }:
-
-stdenv.mkDerivation rec {
-  pname = "burpsuite";
-  version = "2021.12";
-
-  src = fetchurl {
-    name = "burpsuite.jar";
-    urls = [
-      "https://portswigger.net/Burp/Releases/Download?productId=100&version=${version}&type=Jar"
-      "https://web.archive.org/web/https://portswigger.net/Burp/Releases/Download?productId=100&version=${version}&type=Jar"
-    ];
-    sha256 = "sha256-BLX/SgHctXciOZoA6Eh4zuDJoxNSZgvoj2Teg1fV80g=";
-  };
-
-  dontUnpack = true;
-  dontBuild = true;
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/bin
-    echo '#!${runtimeShell}
-    eval "$(${unzip}/bin/unzip -p ${src} chromium.properties)"
-    mkdir -p "$HOME/.BurpSuite/burpbrowser/$linux64"
-    ln -sf "${chromium}/bin/chromium" "$HOME/.BurpSuite/burpbrowser/$linux64/chrome"
-    exec ${jdk11}/bin/java -jar ${src} "$@"' > $out/bin/burpsuite
-    chmod +x $out/bin/burpsuite
-
-    runHook postInstall
-  '';
-
-  preferLocalBuild = true;
-
-  meta = with lib; {
-    description = "An integrated platform for performing security testing of web applications";
-    longDescription = ''
-      Burp Suite is an integrated platform for performing security testing of web applications.
-      Its various tools work seamlessly together to support the entire testing process, from
-      initial mapping and analysis of an application's attack surface, through to finding and
-      exploiting security vulnerabilities.
-    '';
-    homepage = "https://portswigger.net/burp/";
-    downloadPage = "https://portswigger.net/burp/freedownload";
-    sourceProvenance = with sourceTypes; [ binaryBytecode ];
-    license = licenses.unfree;
-    platforms = jdk11.meta.platforms;
-    hydraPlatforms = [];
-    maintainers = with maintainers; [ bennofs ];
-  };
-}
