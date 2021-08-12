From: "Pooya Moradi" <pvonmoradi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/25] teensy-loader-cli: move the directory to pkgs/development/embedded/
Date: Thu, 12 Aug 2021 19:02:33 +0000
Message-ID: <133653.patch.7a069de4684b@nixpkgs.nixlore.dev>
In-Reply-To: <133653@nixpkgs.nixlore.dev>
References: <133653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133653/commits/7a069de4684bcbdd3f2f12596acb9e778e7b909e
X-GitHub-Login: pvonmoradi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../embedded/teensy-loader-cli/default.nix    | 46 +++++++++++++++++++
 .../tools/misc/teensy-loader-cli/default.nix  | 46 -------------------
 pkgs/top-level/all-packages.nix               |  2 +-
 3 files changed, 47 insertions(+), 47 deletions(-)
 create mode 100644 pkgs/development/embedded/teensy-loader-cli/default.nix
 delete mode 100644 pkgs/development/tools/misc/teensy-loader-cli/default.nix

diff --git a/pkgs/development/embedded/teensy-loader-cli/default.nix b/pkgs/development/embedded/teensy-loader-cli/default.nix
new file mode 100644
index 000000000000..ccae93770249
--- /dev/null
+++ b/pkgs/development/embedded/teensy-loader-cli/default.nix
@@ -0,0 +1,46 @@
+{ stdenv
+, lib
+, fetchFromGitHub
+, go-md2man
+, installShellFiles
+, libusb-compat-0_1
+}:
+
+stdenv.mkDerivation rec {
+  pname = "teensy-loader-cli";
+  version = "2.1+unstable=2021-04-10";
+
+  src = fetchFromGitHub {
+    owner = "PaulStoffregen";
+    repo = "teensy_loader_cli";
+    rev = "9dbbfa3b367b6c37e91e8a42dae3c6edfceccc4d";
+    sha256 = "lQ1XtaWPr6nvE8NArD1980QVOH6NggO3FlfsntUjY7s=";
+  };
+
+  nativeBuildInputs = [
+    go-md2man
+    installShellFiles
+  ];
+
+  buildInputs = [
+    libusb-compat-0_1
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm555 teensy_loader_cli $out/bin/teensy-loader-cli
+    install -Dm444 -t $out/share/doc/${pname} *.md *.txt
+    go-md2man -in README.md -out ${pname}.1
+    installManPage *.1
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "Firmware uploader for the Teensy microcontroller boards";
+    homepage = "https://www.pjrc.com/teensy/";
+    license = licenses.gpl3Only;
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/development/tools/misc/teensy-loader-cli/default.nix b/pkgs/development/tools/misc/teensy-loader-cli/default.nix
deleted file mode 100644
index ccae93770249..000000000000
--- a/pkgs/development/tools/misc/teensy-loader-cli/default.nix
+++ /dev/null
@@ -1,46 +0,0 @@
-{ stdenv
-, lib
-, fetchFromGitHub
-, go-md2man
-, installShellFiles
-, libusb-compat-0_1
-}:
-
-stdenv.mkDerivation rec {
-  pname = "teensy-loader-cli";
-  version = "2.1+unstable=2021-04-10";
-
-  src = fetchFromGitHub {
-    owner = "PaulStoffregen";
-    repo = "teensy_loader_cli";
-    rev = "9dbbfa3b367b6c37e91e8a42dae3c6edfceccc4d";
-    sha256 = "lQ1XtaWPr6nvE8NArD1980QVOH6NggO3FlfsntUjY7s=";
-  };
-
-  nativeBuildInputs = [
-    go-md2man
-    installShellFiles
-  ];
-
-  buildInputs = [
-    libusb-compat-0_1
-  ];
-
-  installPhase = ''
-    runHook preInstall
-
-    install -Dm555 teensy_loader_cli $out/bin/teensy-loader-cli
-    install -Dm444 -t $out/share/doc/${pname} *.md *.txt
-    go-md2man -in README.md -out ${pname}.1
-    installManPage *.1
-
-    runHook postInstall
-  '';
-
-  meta = with lib; {
-    description = "Firmware uploader for the Teensy microcontroller boards";
-    homepage = "https://www.pjrc.com/teensy/";
-    license = licenses.gpl3Only;
-    platforms = platforms.unix;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 92a39242d65b..5b30721f4143 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14528,7 +14528,7 @@ with pkgs;
 
   teensyduino = arduino-core.override { withGui = true; withTeensyduino = true; };
 
-  teensy-loader-cli = callPackage ../development/tools/misc/teensy-loader-cli { };
+  teensy-loader-cli = callPackage ../development/embedded/teensy-loader-cli { };
 
   terracognita = callPackage ../development/tools/misc/terracognita { };
 
