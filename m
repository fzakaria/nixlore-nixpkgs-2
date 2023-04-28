From: "Soner Sayakci" <s.sayakci@shopware.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] dart-sass-embedded: init at 1.62.1
Date: Fri, 28 Apr 2023 10:45:19 +0000
Message-ID: <228716.patch.b7b2b2ad28d1@nixpkgs.nixlore.dev>
In-Reply-To: <228716@nixpkgs.nixlore.dev>
References: <228716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228716/commits/b7b2b2ad28d17da94727b364507f772ea9366791
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/dart-sass-embedded/default.nix | 49 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  2 +
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/misc/dart-sass-embedded/default.nix

diff --git a/pkgs/misc/dart-sass-embedded/default.nix b/pkgs/misc/dart-sass-embedded/default.nix
new file mode 100644
index 000000000000..18ba6f9472cb
--- /dev/null
+++ b/pkgs/misc/dart-sass-embedded/default.nix
@@ -0,0 +1,49 @@
+{ lib
+, stdenvNoCC
+, fetchurl
+, autoPatchelfHook
+}:
+
+stdenvNoCC.mkDerivation rec {
+  pname = "dart-sass-embedded";
+  version = "1.62.1";
+
+  dontConfigure = true;
+  dontBuild = true;
+
+  nativeBuildInputs = lib.optional stdenvNoCC.hostPlatform.isLinux autoPatchelfHook;
+
+  src = let base = "https://github.com/sass/dart-sass-embedded/releases/download/${version}/sass_embedded-${version}"; in
+    fetchurl {
+      "x86_64-linux" = {
+        url = "${base}-linux-x64.tar.gz";
+        hash = "sha256-NXTadacyKlOQNGSLj/hP8syhYuuSTXK2Y9cYzTk28HU=";
+      };
+      "aarch64-linux" = {
+        url = "${base}-linux-arm64.tar.gz";
+        hash = "sha256-DX29U1AjmqVhKFgzP+71vsdoMjQ13IS93PZ1JLOA7bA=";
+      };
+      "x86_64-darwin" = {
+        url = "${base}-macos-x64.tar.gz";
+        hash = "sha256-0oyb9YBKoPNaWFLbIUZOJc5yK11uDYyAKKW4urkmRJQ=";
+      };
+      "aarch64-darwin" = {
+        url = "${base}-macos-arm64.tar.gz";
+        hash = "sha256-dkBcdVbxolK8xXYaOHot0s9FxGmfhMNAEoZqo+2LRfk=";
+      };
+    }."${stdenvNoCC.hostPlatform.system}" or (throw "Unsupported system ${stdenvNoCC.hostPlatform.system}");
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp -r * $out
+    ln -s $out/dart-sass-embedded $out/bin/dart-sass-embedded
+  '';
+
+  meta = with lib; {
+    description = "A wrapper for Dart Sass that implements the compiler side of the Embedded Sass protocol";
+    homepage = "https://github.com/sass/dart-sass-embedded";
+    changelog = "https://github.com/sass/dart-sass-embedded/blob/${version}/CHANGELOG.md";
+    license = licenses.mit;
+    maintainers = with maintainers; [ shyim ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 82e27448e190..a3e210c8c1c0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16632,6 +16632,8 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) Security;
   };
 
+  dart-sass-embedded = callPackage ../misc/dart-sass-embedded { };
+
   clojupyter = callPackage ../applications/editors/jupyter-kernels/clojupyter {
     jre = jre8;
   };
