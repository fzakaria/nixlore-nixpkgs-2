From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/13] vscode-extensions.chenglou92.rescript-vscode: renamed directory
Date: Sat, 18 Mar 2023 17:16:46 +0000
Message-ID: <221878.patch.bf8bf9eafbd7@nixpkgs.nixlore.dev>
In-Reply-To: <221878@nixpkgs.nixlore.dev>
References: <221878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221878/commits/bf8bf9eafbd7f6b6245aef67fd39f14104662b78
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../chenglou92.rescript-vscode/default.nix    | 29 ++++++++++++++++
 .../rescript-editor-analysis.nix              | 34 +++++++++++++++++++
 .../editors/vscode/extensions/default.nix     |  2 +-
 .../vscode/extensions/rescript/default.nix    | 29 ----------------
 .../rescript/rescript-editor-analysis.nix     | 34 -------------------
 5 files changed, 64 insertions(+), 64 deletions(-)
 create mode 100644 pkgs/applications/editors/vscode/extensions/chenglou92.rescript-vscode/default.nix
 create mode 100644 pkgs/applications/editors/vscode/extensions/chenglou92.rescript-vscode/rescript-editor-analysis.nix
 delete mode 100644 pkgs/applications/editors/vscode/extensions/rescript/default.nix
 delete mode 100644 pkgs/applications/editors/vscode/extensions/rescript/rescript-editor-analysis.nix

diff --git a/pkgs/applications/editors/vscode/extensions/chenglou92.rescript-vscode/default.nix b/pkgs/applications/editors/vscode/extensions/chenglou92.rescript-vscode/default.nix
new file mode 100644
index 000000000000..1f92e600f40f
--- /dev/null
+++ b/pkgs/applications/editors/vscode/extensions/chenglou92.rescript-vscode/default.nix
@@ -0,0 +1,29 @@
+{ lib, stdenv, vscode-utils, callPackage }:
+let
+  version = "1.8.1";
+  rescript-editor-analysis = callPackage ./rescript-editor-analysis.nix { inherit version; };
+  arch =
+    if stdenv.isLinux then "linux"
+    else if stdenv.isDarwin then "darwin"
+    else throw "Unsupported platform";
+  analysisDir = "server/analysis_binaries/${arch}";
+in
+vscode-utils.buildVscodeMarketplaceExtension rec {
+  mktplcRef = {
+    name = "rescript-vscode";
+    publisher = "chenglou92";
+    inherit version;
+    sha256 = "sha256-XZG0PRzc3wyAVq9tQeGDlaUZg5YAgkPxJ3NsrdUHoOk=";
+  };
+  postPatch = ''
+    rm -r ${analysisDir}
+    ln -s ${rescript-editor-analysis}/bin ${analysisDir}
+  '';
+
+  meta = with lib; {
+    description = "The official VSCode plugin for ReScript";
+    homepage = "https://github.com/rescript-lang/rescript-vscode";
+    maintainers = with maintainers; [ dlip jayesh-bhoot ];
+    license = licenses.mit;
+  };
+}
diff --git a/pkgs/applications/editors/vscode/extensions/chenglou92.rescript-vscode/rescript-editor-analysis.nix b/pkgs/applications/editors/vscode/extensions/chenglou92.rescript-vscode/rescript-editor-analysis.nix
new file mode 100644
index 000000000000..a87cd0943428
--- /dev/null
+++ b/pkgs/applications/editors/vscode/extensions/chenglou92.rescript-vscode/rescript-editor-analysis.nix
@@ -0,0 +1,34 @@
+{ lib, stdenv, fetchFromGitHub, bash, ocaml, dune_3, version }:
+
+stdenv.mkDerivation {
+  pname = "rescript-editor-analysis";
+  inherit version;
+
+  src = fetchFromGitHub {
+    owner = "rescript-lang";
+    repo = "rescript-vscode";
+    rev = version;
+    sha256 = "sha256-a8otK0BxZbl0nOp4QWQRkjb5fM85JA4nVkLuKAz71xU=";
+  };
+
+  nativeBuildInputs = [ ocaml dune_3 ];
+
+  # Skip testing phases because they need to download and install node modules
+  postPatch = ''
+    cd analysis
+    substituteInPlace Makefile \
+      --replace "build: build-analysis-binary build-reanalyze build-tests" "build: build-analysis-binary" \
+      --replace "test: test-analysis-binary test-reanalyze" "test: test-analysis-binary"
+  '';
+
+  installPhase = ''
+    install -D -m0555 rescript-editor-analysis.exe $out/bin/rescript-editor-analysis.exe
+  '';
+
+  meta = with lib; {
+    description = "Analysis binary for the ReScript VSCode plugin";
+    homepage = "https://github.com/rescript-lang/rescript-vscode";
+    maintainers = with maintainers; [ dlip jayesh-bhoot ];
+    license = licenses.mit;
+  };
+}
diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index c37bc7f85076..bbac7ed7672c 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -635,7 +635,7 @@ let
         };
       };
 
-      chenglou92.rescript-vscode = callPackage ./rescript { };
+      chenglou92.rescript-vscode = callPackage ./chenglou92.rescript-vscode { };
 
       christian-kohler.path-intellisense = buildVscodeMarketplaceExtension {
         mktplcRef = {
diff --git a/pkgs/applications/editors/vscode/extensions/rescript/default.nix b/pkgs/applications/editors/vscode/extensions/rescript/default.nix
deleted file mode 100644
index 1f92e600f40f..000000000000
--- a/pkgs/applications/editors/vscode/extensions/rescript/default.nix
+++ /dev/null
@@ -1,29 +0,0 @@
-{ lib, stdenv, vscode-utils, callPackage }:
-let
-  version = "1.8.1";
-  rescript-editor-analysis = callPackage ./rescript-editor-analysis.nix { inherit version; };
-  arch =
-    if stdenv.isLinux then "linux"
-    else if stdenv.isDarwin then "darwin"
-    else throw "Unsupported platform";
-  analysisDir = "server/analysis_binaries/${arch}";
-in
-vscode-utils.buildVscodeMarketplaceExtension rec {
-  mktplcRef = {
-    name = "rescript-vscode";
-    publisher = "chenglou92";
-    inherit version;
-    sha256 = "sha256-XZG0PRzc3wyAVq9tQeGDlaUZg5YAgkPxJ3NsrdUHoOk=";
-  };
-  postPatch = ''
-    rm -r ${analysisDir}
-    ln -s ${rescript-editor-analysis}/bin ${analysisDir}
-  '';
-
-  meta = with lib; {
-    description = "The official VSCode plugin for ReScript";
-    homepage = "https://github.com/rescript-lang/rescript-vscode";
-    maintainers = with maintainers; [ dlip jayesh-bhoot ];
-    license = licenses.mit;
-  };
-}
diff --git a/pkgs/applications/editors/vscode/extensions/rescript/rescript-editor-analysis.nix b/pkgs/applications/editors/vscode/extensions/rescript/rescript-editor-analysis.nix
deleted file mode 100644
index a87cd0943428..000000000000
--- a/pkgs/applications/editors/vscode/extensions/rescript/rescript-editor-analysis.nix
+++ /dev/null
@@ -1,34 +0,0 @@
-{ lib, stdenv, fetchFromGitHub, bash, ocaml, dune_3, version }:
-
-stdenv.mkDerivation {
-  pname = "rescript-editor-analysis";
-  inherit version;
-
-  src = fetchFromGitHub {
-    owner = "rescript-lang";
-    repo = "rescript-vscode";
-    rev = version;
-    sha256 = "sha256-a8otK0BxZbl0nOp4QWQRkjb5fM85JA4nVkLuKAz71xU=";
-  };
-
-  nativeBuildInputs = [ ocaml dune_3 ];
-
-  # Skip testing phases because they need to download and install node modules
-  postPatch = ''
-    cd analysis
-    substituteInPlace Makefile \
-      --replace "build: build-analysis-binary build-reanalyze build-tests" "build: build-analysis-binary" \
-      --replace "test: test-analysis-binary test-reanalyze" "test: test-analysis-binary"
-  '';
-
-  installPhase = ''
-    install -D -m0555 rescript-editor-analysis.exe $out/bin/rescript-editor-analysis.exe
-  '';
-
-  meta = with lib; {
-    description = "Analysis binary for the ReScript VSCode plugin";
-    homepage = "https://github.com/rescript-lang/rescript-vscode";
-    maintainers = with maintainers; [ dlip jayesh-bhoot ];
-    license = licenses.mit;
-  };
-}
