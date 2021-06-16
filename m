From: "AndersonTorres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Rename commander-x16 to commanderx16
Date: Wed, 16 Jun 2021 18:51:24 +0000
Message-ID: <127123.patch.ddc6655e3476@nixpkgs.nixlore.dev>
In-Reply-To: <127123@nixpkgs.nixlore.dev>
References: <127123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127123/commits/ddc6655e34764e85c26d1f4aee6578bd8f67181a
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After all, it is the upstream name.
---
 .../misc/emulators/commander-x16/emulator.nix | 42 -----------------
 pkgs/misc/emulators/commander-x16/rom.nix     | 46 -------------------
 pkgs/misc/emulators/commander-x16/run.nix     | 39 ----------------
 pkgs/misc/emulators/commanderx16/emulator.nix | 42 +++++++++++++++++
 pkgs/misc/emulators/commanderx16/rom.nix      | 46 +++++++++++++++++++
 pkgs/misc/emulators/commanderx16/run.nix      | 39 ++++++++++++++++
 pkgs/top-level/all-packages.nix               |  6 +--
 7 files changed, 130 insertions(+), 130 deletions(-)
 delete mode 100644 pkgs/misc/emulators/commander-x16/emulator.nix
 delete mode 100644 pkgs/misc/emulators/commander-x16/rom.nix
 delete mode 100644 pkgs/misc/emulators/commander-x16/run.nix
 create mode 100644 pkgs/misc/emulators/commanderx16/emulator.nix
 create mode 100644 pkgs/misc/emulators/commanderx16/rom.nix
 create mode 100644 pkgs/misc/emulators/commanderx16/run.nix

diff --git a/pkgs/misc/emulators/commander-x16/emulator.nix b/pkgs/misc/emulators/commander-x16/emulator.nix
deleted file mode 100644
index 73442215ff1e..000000000000
--- a/pkgs/misc/emulators/commander-x16/emulator.nix
+++ /dev/null
@@ -1,42 +0,0 @@
-{ stdenv
-, lib
-, fetchFromGitHub
-, SDL2
-}:
-
-stdenv.mkDerivation rec {
-  pname = "x16-emulator";
-  version = "38";
-
-  src = fetchFromGitHub {
-    owner = "commanderx16";
-    repo = pname;
-    rev = "r${version}";
-    sha256 = "WNRq/m97NpOBWIk6mtxBAKmkxCGWacWjXeOvIhBrkYE=";
-  };
-
-  dontConfigure = true;
-
-  buildInputs = [ SDL2 ];
-
-  installPhase = ''
-    runHook preInstall
-    install -D --mode 755 --target-directory $out/bin/ x16emu
-    install -D --mode 444 --target-directory $out/share/doc/${pname} README.md
-    runHook postInstall
-  '';
-
-  meta = with lib; {
-    homepage = "https://www.commanderx16.com/forum/index.php?/home/";
-    description = "The official emulator of CommanderX16 8-bit computer";
-    license = licenses.bsd2;
-    maintainers = with maintainers; [ AndersonTorres ];
-    platforms = SDL2.meta.platforms;
-  };
-
-  passthru = {
-    # upstream project recommends emulator and rom synchronized;
-    # passing through the version is useful to ensure this
-    inherit version;
-  };
-}
diff --git a/pkgs/misc/emulators/commander-x16/rom.nix b/pkgs/misc/emulators/commander-x16/rom.nix
deleted file mode 100644
index 5da77ebceefe..000000000000
--- a/pkgs/misc/emulators/commander-x16/rom.nix
+++ /dev/null
@@ -1,46 +0,0 @@
-{ stdenv
-, lib
-, fetchFromGitHub
-, cc65
-}:
-
-stdenv.mkDerivation rec {
-  pname = "x16-rom";
-  version = "38";
-
-  src = fetchFromGitHub {
-    owner = "commanderx16";
-    repo = pname;
-    rev = "r${version}";
-    sha256 = "xaqF0ppB7I7ST8Uh3jPbC14uRAb/WH21tHlNeTvYpoI=";
-  };
-
-  nativeBuildInputs = [ cc65 ];
-
-  postPatch = ''
-    patchShebangs scripts/
-  '';
-
-  dontConfigure = true;
-
-  installPhase = ''
-    runHook preInstall
-    install -D --mode 444 --target-directory $out/share/${pname} build/x16/rom.bin
-    install -D --mode 444 --target-directory $out/share/doc/${pname} README.md
-    runHook postInstall
-  '';
-
-  meta = with lib; {
-    homepage = "https://www.commanderx16.com/forum/index.php?/home/";
-    description = "ROM file for CommanderX16 8-bit computer";
-    license = licenses.bsd2;
-    maintainers = with maintainers; [ AndersonTorres ];
-    platforms = cc65.meta.platforms;
-  };
-
-  passthru = {
-    # upstream project recommends emulator and rom synchronized;
-    # passing through the version is useful to ensure this
-    inherit version;
-  };
-}
diff --git a/pkgs/misc/emulators/commander-x16/run.nix b/pkgs/misc/emulators/commander-x16/run.nix
deleted file mode 100644
index cf14252b487c..000000000000
--- a/pkgs/misc/emulators/commander-x16/run.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{ lib
-, stdenv
-, runtimeShell
-, symlinkJoin
-, writeTextFile
-}:
-
-{ emulator, rom }:
-
-assert emulator.version == rom.version;
-
-let
-  runScript = writeTextFile {
-    name = "run-x16";
-    text = ''
-      #!${runtimeShell}
-
-      defaultRom="${rom}/share/x16-rom/rom.bin"
-
-      exec "${emulator}/bin/x16emu" -rom $defaultRom "$@"
-    '';
-    executable = true;
-    destination = "/bin/run-x16";
-  };
-in
-symlinkJoin {
-  name = "run-x16-${emulator.version}";
-
-  paths = [
-    emulator
-    rom
-    runScript
-  ];
-}
-# TODO [ AndersonTorres ]:
-
-# 1. Parse the command line in order to allow the user to set an optional
-# rom-file
-# 2. generate runScript based on symlinkJoin (maybe a postBuild?)
diff --git a/pkgs/misc/emulators/commanderx16/emulator.nix b/pkgs/misc/emulators/commanderx16/emulator.nix
new file mode 100644
index 000000000000..73442215ff1e
--- /dev/null
+++ b/pkgs/misc/emulators/commanderx16/emulator.nix
@@ -0,0 +1,42 @@
+{ stdenv
+, lib
+, fetchFromGitHub
+, SDL2
+}:
+
+stdenv.mkDerivation rec {
+  pname = "x16-emulator";
+  version = "38";
+
+  src = fetchFromGitHub {
+    owner = "commanderx16";
+    repo = pname;
+    rev = "r${version}";
+    sha256 = "WNRq/m97NpOBWIk6mtxBAKmkxCGWacWjXeOvIhBrkYE=";
+  };
+
+  dontConfigure = true;
+
+  buildInputs = [ SDL2 ];
+
+  installPhase = ''
+    runHook preInstall
+    install -D --mode 755 --target-directory $out/bin/ x16emu
+    install -D --mode 444 --target-directory $out/share/doc/${pname} README.md
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    homepage = "https://www.commanderx16.com/forum/index.php?/home/";
+    description = "The official emulator of CommanderX16 8-bit computer";
+    license = licenses.bsd2;
+    maintainers = with maintainers; [ AndersonTorres ];
+    platforms = SDL2.meta.platforms;
+  };
+
+  passthru = {
+    # upstream project recommends emulator and rom synchronized;
+    # passing through the version is useful to ensure this
+    inherit version;
+  };
+}
diff --git a/pkgs/misc/emulators/commanderx16/rom.nix b/pkgs/misc/emulators/commanderx16/rom.nix
new file mode 100644
index 000000000000..5da77ebceefe
--- /dev/null
+++ b/pkgs/misc/emulators/commanderx16/rom.nix
@@ -0,0 +1,46 @@
+{ stdenv
+, lib
+, fetchFromGitHub
+, cc65
+}:
+
+stdenv.mkDerivation rec {
+  pname = "x16-rom";
+  version = "38";
+
+  src = fetchFromGitHub {
+    owner = "commanderx16";
+    repo = pname;
+    rev = "r${version}";
+    sha256 = "xaqF0ppB7I7ST8Uh3jPbC14uRAb/WH21tHlNeTvYpoI=";
+  };
+
+  nativeBuildInputs = [ cc65 ];
+
+  postPatch = ''
+    patchShebangs scripts/
+  '';
+
+  dontConfigure = true;
+
+  installPhase = ''
+    runHook preInstall
+    install -D --mode 444 --target-directory $out/share/${pname} build/x16/rom.bin
+    install -D --mode 444 --target-directory $out/share/doc/${pname} README.md
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    homepage = "https://www.commanderx16.com/forum/index.php?/home/";
+    description = "ROM file for CommanderX16 8-bit computer";
+    license = licenses.bsd2;
+    maintainers = with maintainers; [ AndersonTorres ];
+    platforms = cc65.meta.platforms;
+  };
+
+  passthru = {
+    # upstream project recommends emulator and rom synchronized;
+    # passing through the version is useful to ensure this
+    inherit version;
+  };
+}
diff --git a/pkgs/misc/emulators/commanderx16/run.nix b/pkgs/misc/emulators/commanderx16/run.nix
new file mode 100644
index 000000000000..cf14252b487c
--- /dev/null
+++ b/pkgs/misc/emulators/commanderx16/run.nix
@@ -0,0 +1,39 @@
+{ lib
+, stdenv
+, runtimeShell
+, symlinkJoin
+, writeTextFile
+}:
+
+{ emulator, rom }:
+
+assert emulator.version == rom.version;
+
+let
+  runScript = writeTextFile {
+    name = "run-x16";
+    text = ''
+      #!${runtimeShell}
+
+      defaultRom="${rom}/share/x16-rom/rom.bin"
+
+      exec "${emulator}/bin/x16emu" -rom $defaultRom "$@"
+    '';
+    executable = true;
+    destination = "/bin/run-x16";
+  };
+in
+symlinkJoin {
+  name = "run-x16-${emulator.version}";
+
+  paths = [
+    emulator
+    rom
+    runScript
+  ];
+}
+# TODO [ AndersonTorres ]:
+
+# 1. Parse the command line in order to allow the user to set an optional
+# rom-file
+# 2. generate runScript based on symlinkJoin (maybe a postBuild?)
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 07ec28f70e85..4ce864d09b22 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -31615,9 +31615,9 @@ in
 
   yapesdl = callPackage ../misc/emulators/yapesdl { };
 
-  x16-emulator = callPackage ../misc/emulators/commander-x16/emulator.nix { };
-  x16-rom = callPackage ../misc/emulators/commander-x16/rom.nix { };
-  x16-run = (callPackage ../misc/emulators/commander-x16/run.nix { }) {
+  x16-emulator = callPackage ../misc/emulators/commanderx16/emulator.nix { };
+  x16-rom = callPackage ../misc/emulators/commanderx16/rom.nix { };
+  x16-run = (callPackage ../misc/emulators/commanderx16/run.nix { }) {
     emulator = x16-emulator;
     rom = x16-rom;
   };
