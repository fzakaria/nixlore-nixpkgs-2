From: "Even Brenden" <evenbrenden@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] trse: init at 0.13.337
Date: Wed, 26 Jan 2022 11:58:01 +0000
Message-ID: <156846.patch.b876d9a96806@nixpkgs.nixlore.dev>
In-Reply-To: <156846@nixpkgs.nixlore.dev>
References: <156846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156846/commits/b876d9a968069d88c49a5cb1caa0e49187db038e
X-GitHub-Login: evenbrenden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/trse/default.nix | 57 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  2 +
 pkgs/top-level/qt5-packages.nix            |  2 +
 3 files changed, 61 insertions(+)
 create mode 100644 pkgs/applications/editors/trse/default.nix

diff --git a/pkgs/applications/editors/trse/default.nix b/pkgs/applications/editors/trse/default.nix
new file mode 100644
index 000000000000..70b7a16be34e
--- /dev/null
+++ b/pkgs/applications/editors/trse/default.nix
@@ -0,0 +1,57 @@
+{ stdenv
+, fetchFromGitHub
+, lib
+, libGL
+, lua
+, qmake
+, qtbase
+, wrapQtAppsHook
+}:
+
+stdenv.mkDerivation {
+  pname = "trse";
+  version = "0.13.337";
+
+  src = fetchFromGitHub {
+    owner = "leuat";
+    repo = "TRSE";
+    rev = "a06ab438db51e31eedf1c9329316672783e7b9e8";
+    sha256 = "1hmihjrcvlwvr39737rbvl6nyib1mxzxbbjxfqxpmhw6n14qgi4p";
+  };
+
+  nativeBuildInputs = [
+    qmake
+    wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    libGL
+    lua
+    qtbase
+  ];
+
+  qmakeFlags = [
+    "TRSE.pro"
+  ];
+
+  postInstall = ''
+    cp -r Publish/project_templates $out
+    cp -r Publish/source/themes $out
+    cp -r Publish/tutorials $out
+    cp -r units $out
+  '';
+
+  meta = with lib; {
+    description = "Turbo Rascal Syntax Error";
+    longDescription = ''
+      TRSE (or its full original name "Turbo Rascal Syntax error, ";" expected
+      but "BEGIN") is a complete suite (IDE, compiler, programming language and
+      resource editor) intended for developing games/demos for 8/16-bit lines
+      of computers.
+    '';
+    homepage = "https://lemonspawn.com/turbo-rascal-syntax-error-expected-but-begin/";
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ evenbrenden ];
+    platforms = [ "x86_64-linux" ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 778ce279d7e6..08a134f3dc88 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15317,6 +15317,8 @@ with pkgs;
 
   qxmledit = libsForQt5.callPackage ../applications/editors/qxmledit {} ;
 
+  trse = libsForQt5.callPackage ../applications/editors/trse { };
+
   r10k = callPackage ../tools/system/r10k { };
 
   radare2 = callPackage ../development/tools/analysis/radare2 ({
diff --git a/pkgs/top-level/qt5-packages.nix b/pkgs/top-level/qt5-packages.nix
index d9cc05afe713..2cbf2cc9c87c 100644
--- a/pkgs/top-level/qt5-packages.nix
+++ b/pkgs/top-level/qt5-packages.nix
@@ -218,6 +218,8 @@ in (kdeFrameworks // plasmaMobileGear // plasma5 // plasma5.thirdParty // kdeGea
 
   telepathy = callPackage ../development/libraries/telepathy/qt { };
 
+  trse = callPackage ../applications/editors/trse {};
+
   qtwebkit-plugins = callPackage ../development/libraries/qtwebkit-plugins { };
 
   # Not a library, but we do want it to be built for every qt version there
