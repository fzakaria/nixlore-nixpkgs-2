From: "nanashi0x74" <rian.lindenberger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dcm: init at 1.9.0
Date: Thu, 03 Aug 2023 20:34:28 +0000
Message-ID: <247027.patch.bb6d401dd9bb@nixpkgs.nixlore.dev>
In-Reply-To: <247027@nixpkgs.nixlore.dev>
References: <247027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247027/commits/bb6d401dd9bbbc349481363c82f9910368d9bf09
X-GitHub-Login: NANASHI0X74
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/analysis/dcm/default.nix            | 47 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/development/tools/analysis/dcm/default.nix

diff --git a/pkgs/development/tools/analysis/dcm/default.nix b/pkgs/development/tools/analysis/dcm/default.nix
new file mode 100644
index 000000000000..b9c0c4ec160f
--- /dev/null
+++ b/pkgs/development/tools/analysis/dcm/default.nix
@@ -0,0 +1,47 @@
+{ lib
+, fetchzip
+, stdenv
+, buildFHSEnv
+}:
+
+let
+  version = "1.9.0";
+  srcs = {
+    x86_64-linux = fetchzip {
+      url = "https://github.com/CQLabs/homebrew-dcm/releases/download/${version}/dcm-linux-x64-release.zip";
+      hash = "sha256-03++l8jDvvtg2hdSgQB6G89ca3bqzqSLair/9hRE8wc=";
+    };
+    x86_64-darwin = fetchzip {
+      url = "https://github.com/CQLabs/homebrew-dcm/releases/download/${version}/dcm-macos-x64-release.zip";
+      hash = "sha256-tNUfhgKEH0uVVYCFQ6rJpMhujvod9SOzkih4BMGNAyQ=";
+    };
+    aarch64-darwin = fetchzip {
+      url = "https://github.com/CQLabs/homebrew-dcm/releases/download/${version}/dcm-macos-arm-release.zip";
+      hash = "sha256-LOm5grxP1s83rizsPxCB7Cuo1OQUFNqew/e0bxYGaGM=";
+    };
+  };
+  src = srcs.${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
+
+  dcm-unwrapped = stdenv.mkDerivation {
+    pname = "dcm-unwrapped";
+    inherit src version;
+    installPhase = ''
+      install -m755 -D dcm $out/bin/dcm
+    '';
+    dontFixup = true;
+  };
+in
+buildFHSEnv {
+  name = "dcm";
+  targetPkgs = pkgs: [ dcm-unwrapped ];
+  runScript = "dcm";
+
+  meta = {
+    description = "static code analysis tool for dart";
+    homepage = "https://dcm.dev";
+    license = lib.licenses.unfree;
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+    maintainers = [ lib.maintainers.NANASHI0X74 ];
+    platforms = [ "x86_64-linux" "x86_64-darwin" "aarch64-darwin" ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9b94fdd30dc5..18c04941ba45 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3610,6 +3610,8 @@ with pkgs;
 
   codeql = callPackage ../development/tools/analysis/codeql { };
 
+  dcm = callPackage ../development/tools/analysis/dcm { };
+
   fedora-backgrounds = callPackage ../data/misc/fedora-backgrounds { };
 
   ccextractor = callPackage ../applications/video/ccextractor { };
