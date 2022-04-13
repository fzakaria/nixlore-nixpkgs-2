From: "Jappie Klooster" <jappieklooster@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] burpsuit-pro: init at 2022.3.4
Date: Wed, 13 Apr 2022 14:11:36 +0000
Message-ID: <168491.patch.0ce2f4583873@nixpkgs.nixlore.dev>
In-Reply-To: <168491@nixpkgs.nixlore.dev>
References: <168491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168491/commits/0ce2f458387317b537830a34cbd3f6bebcb7a585
X-GitHub-Login: jappeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

there was already a community edition.
But this doesn't include the active scan which I needed.
The build succeed but the program needs a license key

Fixup name
---
 pkgs/tools/networking/burpsuite/pro.nix | 52 +++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix         |  1 +
 2 files changed, 53 insertions(+)
 create mode 100644 pkgs/tools/networking/burpsuite/pro.nix

diff --git a/pkgs/tools/networking/burpsuite/pro.nix b/pkgs/tools/networking/burpsuite/pro.nix
new file mode 100644
index 000000000000..07b26fb76178
--- /dev/null
+++ b/pkgs/tools/networking/burpsuite/pro.nix
@@ -0,0 +1,52 @@
+{ lib, stdenv, fetchurl, jdk11, runtimeShell, unzip, chromium }:
+
+stdenv.mkDerivation rec {
+  pname = "burpsuite-pro";
+  version = "2022.3.4";
+
+  src = fetchurl {
+    name = "burpsuite.jar";
+    urls = [
+      "https://portswigger-cdn.net/burp/releases/download?product=pro&version=${version}&type=Jar"
+    ];
+    sha256 = "sha256:0p9cmaqfaqycvpvl7jbdgshlc4wg6b6wvpja4wnw8349bbcbx4np";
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
+    exec ${jdk11}/bin/java -jar ${src} "$@"' > $out/bin/burpsuite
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
+
+      Note that you need to get a trial key or a subscription on burpsuite to use this package.
+      Eg: https://portswigger.net/burp/pro/trial
+      It gives the active scan option.
+    '';
+    homepage = "https://portswigger.net/burp/pro";
+    downloadPage = "https://portswigger.net/burp/releases";
+    license = licenses.unfree;
+    platforms = jdk11.meta.platforms;
+    hydraPlatforms = [];
+    maintainers = with maintainers; [ jappie ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d74be6367612..d9c19c2dc0df 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2510,6 +2510,7 @@ with pkgs;
   bukubrow = callPackage ../tools/networking/bukubrow { };
 
   burpsuite = callPackage ../tools/networking/burpsuite {};
+  burpsuite-pro = callPackage ../tools/networking/burpsuite/pro.nix {};
 
   bs-platform = callPackage ../development/compilers/bs-platform {};
 
