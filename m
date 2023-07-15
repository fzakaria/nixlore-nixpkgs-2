From: "taj-ny" <79316397+taj-ny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] filen-desktop: init at 2.0.22
Date: Sat, 15 Jul 2023 18:03:06 +0000
Message-ID: <243693.patch.3b4e3ca5de55@nixpkgs.nixlore.dev>
In-Reply-To: <243693@nixpkgs.nixlore.dev>
References: <243693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243693/commits/3b4e3ca5de55308a0299387150f6dacaefe2dd6e
X-GitHub-Login: taj-ny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/filen-desktop/default.nix            | 72 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 74 insertions(+)
 create mode 100644 pkgs/applications/misc/filen-desktop/default.nix

diff --git a/pkgs/applications/misc/filen-desktop/default.nix b/pkgs/applications/misc/filen-desktop/default.nix
new file mode 100644
index 000000000000..d50763a074f9
--- /dev/null
+++ b/pkgs/applications/misc/filen-desktop/default.nix
@@ -0,0 +1,72 @@
+{ lib
+, stdenv
+, fetchurl
+, appimageTools
+, undmg
+}:
+
+# Due to how Filen distributes releases, it is not possible to download the latest version.
+# Thus, the application will always have to stay one release behind.
+# https://github.com/FilenCloudDienste/filen-desktop/issues/208
+
+let
+  pname = "filen-desktop";
+  version = "2.0.22";
+
+  src = fetchurl {
+    x86_64-linux = {
+      url = "https://cdn.filen.io/desktop/release/v${version}/filen_x86_64.AppImage";
+      hash = "sha256-Ni5pBPPZTJNO3KcHAj0JtNc/X7bqwBlIMxMTdKEwUhQ=";
+    };
+    x86_64-darwin = {
+      url = "https://cdn.filen.io/desktop/release/v${version}/filen_x64.dmg";
+      hash = "sha256-0Ql5y9+QmvZlXJZZTQC0GiBUaUIWtbhyWcl3TSutwvU=";
+    };
+    aarch64-linux = {
+      url = "https://cdn.filen.io/desktop/release/v${version}/filen_arm64.AppImage";
+      hash = "sha256-30YR2pu0c3iJiS3+bvFLpV+pCRRL1VNr8IP3DLVrAnE=";
+    };
+    aarch64-darwin = {
+      url = "https://cdn.filen.io/desktop/release/v${version}/filen_arm64.dmg";
+      hash = "sha256-3tyotK1tedgx3VlmBCJ1wz0JP8koIOgnIP7pM2XJe+g=";
+    };
+  }.${stdenv.system} or (throw "Unsupported system: ${stdenv.system}.");
+
+  appimageContents = appimageTools.extractType2 { inherit pname version src; };
+
+  linux = appimageTools.wrapType2 rec {
+    inherit pname version src meta;
+
+    extraInstallCommands = ''
+      mv $out/bin/${pname}-${version} $out/bin/${pname}
+
+      install -m 444 -D ${appimageContents}/${pname}.desktop $out/share/applications/${pname}.desktop
+      substituteInPlace $out/share/applications/${pname}.desktop \
+        --replace 'Exec=AppRun' 'Exec=filen-desktop'
+      cp -r ${appimageContents}/usr/share/icons $out/share
+    '';
+  };
+
+  darwin = stdenv.mkDerivation rec {
+    inherit pname version src meta;
+
+    nativeBuildInputs = [ undmg ];
+
+    sourceRoot = "Filen.app";
+
+    installPhase = ''
+      mkdir -p $out/Applications/Filen.app
+      cp -R . $out/Applications/Filen.app
+    '';
+  };
+
+  meta = {
+    description = "Desktop client for Filen.io";
+    homepage = "https://filen.io/";
+    license = lib.licenses.agpl3Plus;
+    changelog = "https://github.com/FilenCloudDienste/filen-desktop/releases/tag/v${version}";
+    maintainers = with lib.maintainers; [ taj-ny ];
+    platforms = [ "x86_64-linux" "x86_64-darwin" "aarch64-linux" "aarch64-darwin" ];
+  };
+in
+if stdenv.isDarwin then darwin else linux
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7ef9a60908ad..6906dc953947 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5156,6 +5156,8 @@ with pkgs;
   # TeX Live; see https://nixos.org/nixpkgs/manual/#sec-language-texlive
   texlive = recurseIntoAttrs (callPackage ../tools/typesetting/tex/texlive { });
 
+  filen-desktop = callPackage ../applications/misc/filen-desktop { };
+
   fop = callPackage ../tools/typesetting/fop {
     jdk = openjdk8;
   };
