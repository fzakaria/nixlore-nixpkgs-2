From: "madonius" <info@madoni.us>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] burpsuite-pro: init at 2022.3.4
Date: Tue, 12 Apr 2022 21:57:53 +0000
Message-ID: <168414.patch.fc4a539637c1@nixpkgs.nixlore.dev>
In-Reply-To: <168414@nixpkgs.nixlore.dev>
References: <168414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168414/commits/fc4a539637c192da260ca861902bfbe0d450de18
X-GitHub-Login: madonius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/burpsuite/professional.nix     | 48 +++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/tools/networking/burpsuite/professional.nix

diff --git a/pkgs/tools/networking/burpsuite/professional.nix b/pkgs/tools/networking/burpsuite/professional.nix
new file mode 100644
index 000000000000..9286d5eb4767
--- /dev/null
+++ b/pkgs/tools/networking/burpsuite/professional.nix
@@ -0,0 +1,48 @@
+{ lib, stdenv, fetchurl, openjdk, runtimeShell, unzip, chromium }:
+stdenv.mkDerivation rec {
+  pname = "burpsuite-pro";
+  version = "2022.3.4";
+
+  src = fetchurl {
+    name = "burpsuite.jar";
+    urls = [
+      "https://portswigger.net/Burp/Releases/Download?product=pro&version=${version}&type=Jar"
+      "https://web.archive.org/web/https://portswigger.net/Burp/Releases/Download?product=pro&version=${version}&type=Jar"
+    ];
+    sha256 = "0p9cmaqfaqycvpvl7jbdgshlc4wg6b6wvpja4wnw8349bbcbx4np";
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
+    exec ${openjdk}/bin/java --illegal-access=permit -jar ${src} "$@"' > $out/bin/burpsuite-pro
+    chmod +x $out/bin/burpsuite-pro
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
+    license = licenses.unfree;
+    platforms = openjdk.meta.platforms;
+    hydraPlatforms = [];
+    maintainers = with maintainers; [ madonius ];
+  };
+}
