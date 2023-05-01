From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/17] slade: move to games/doom-ports
Date: Mon, 01 May 2023 19:29:04 +0000
Message-ID: <229348.patch.d4f76e713c8e@nixpkgs.nixlore.dev>
In-Reply-To: <229348@nixpkgs.nixlore.dev>
References: <229348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229348/commits/d4f76e713c8ed5fcbfdbb8a24481e733897c6374
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/slade/default.nix | 68 ------------------------
 pkgs/applications/misc/slade/git.nix     | 68 ------------------------
 pkgs/games/doom-ports/slade/default.nix  | 68 ++++++++++++++++++++++++
 pkgs/games/doom-ports/slade/git.nix      | 68 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          | 24 ++++-----
 5 files changed, 148 insertions(+), 148 deletions(-)
 delete mode 100644 pkgs/applications/misc/slade/default.nix
 delete mode 100644 pkgs/applications/misc/slade/git.nix
 create mode 100644 pkgs/games/doom-ports/slade/default.nix
 create mode 100644 pkgs/games/doom-ports/slade/git.nix

diff --git a/pkgs/applications/misc/slade/default.nix b/pkgs/applications/misc/slade/default.nix
deleted file mode 100644
index 104b4f4582ea..000000000000
--- a/pkgs/applications/misc/slade/default.nix
+++ /dev/null
@@ -1,68 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, cmake
-, pkg-config
-, which
-, zip
-, wxGTK
-, gtk3
-, sfml
-, fluidsynth
-, curl
-, freeimage
-, ftgl
-, glew
-, lua
-, mpg123
-}:
-
-stdenv.mkDerivation rec {
-  pname = "slade";
-  version = "3.2.2";
-
-  src = fetchFromGitHub {
-    owner = "sirjuddington";
-    repo = "SLADE";
-    rev = version;
-    sha256 = "sha256-UAxGNJ66o5wO8i/g0CgY395uHfJRJSxTlXlBbhgDAbM=";
-  };
-
-  postPatch = lib.optionalString (!stdenv.hostPlatform.isx86) ''
-    sed -i '/-msse/d' src/CMakeLists.txt
-  '';
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-    which
-    zip
-  ];
-
-  buildInputs = [
-    wxGTK
-    gtk3
-    sfml
-    fluidsynth
-    curl
-    freeimage
-    ftgl
-    glew
-    lua
-    mpg123
-  ];
-
-  cmakeFlags = [
-    "-DwxWidgets_LIBRARIES=${wxGTK}/lib"
-  ];
-
-  env.NIX_CFLAGS_COMPILE = "-Wno-narrowing";
-
-  meta = with lib; {
-    description = "Doom editor";
-    homepage = "http://slade.mancubus.net/";
-    license = licenses.gpl2Plus;
-    platforms = platforms.linux;
-    maintainers = with maintainers; [ abbradar ];
-  };
-}
diff --git a/pkgs/applications/misc/slade/git.nix b/pkgs/applications/misc/slade/git.nix
deleted file mode 100644
index 1df734af5e00..000000000000
--- a/pkgs/applications/misc/slade/git.nix
+++ /dev/null
@@ -1,68 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, cmake
-, pkg-config
-, which
-, zip
-, wxGTK
-, gtk3
-, sfml
-, fluidsynth
-, curl
-, freeimage
-, ftgl
-, glew
-, lua
-, mpg123
-}:
-
-stdenv.mkDerivation rec {
-  pname = "slade";
-  version = "unstable-2022-08-15";
-
-  src = fetchFromGitHub {
-    owner = "sirjuddington";
-    repo = "SLADE";
-    rev = "1a0d25eec54f9ca2eb3667676d93fb0b6b6aea26";
-    sha256 = "sha256-mtaJr4HJbp2UnzwaLq12V69DqPYDmSNqMGiuPpMlznI=";
-  };
-
-  postPatch = lib.optionalString (!stdenv.hostPlatform.isx86) ''
-    sed -i '/-msse/d' src/CMakeLists.txt
-  '';
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-    which
-    zip
-  ];
-
-  buildInputs = [
-    wxGTK
-    gtk3
-    sfml
-    fluidsynth
-    curl
-    freeimage
-    ftgl
-    glew
-    lua
-    mpg123
-  ];
-
-  cmakeFlags = [
-    "-DwxWidgets_LIBRARIES=${wxGTK}/lib"
-  ];
-
-  env.NIX_CFLAGS_COMPILE = "-Wno-narrowing";
-
-  meta = with lib; {
-    description = "Doom editor";
-    homepage = "http://slade.mancubus.net/";
-    license = licenses.gpl2Plus;
-    platforms = platforms.linux;
-    maintainers = with maintainers; [ ertes ];
-  };
-}
diff --git a/pkgs/games/doom-ports/slade/default.nix b/pkgs/games/doom-ports/slade/default.nix
new file mode 100644
index 000000000000..104b4f4582ea
--- /dev/null
+++ b/pkgs/games/doom-ports/slade/default.nix
@@ -0,0 +1,68 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, cmake
+, pkg-config
+, which
+, zip
+, wxGTK
+, gtk3
+, sfml
+, fluidsynth
+, curl
+, freeimage
+, ftgl
+, glew
+, lua
+, mpg123
+}:
+
+stdenv.mkDerivation rec {
+  pname = "slade";
+  version = "3.2.2";
+
+  src = fetchFromGitHub {
+    owner = "sirjuddington";
+    repo = "SLADE";
+    rev = version;
+    sha256 = "sha256-UAxGNJ66o5wO8i/g0CgY395uHfJRJSxTlXlBbhgDAbM=";
+  };
+
+  postPatch = lib.optionalString (!stdenv.hostPlatform.isx86) ''
+    sed -i '/-msse/d' src/CMakeLists.txt
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    which
+    zip
+  ];
+
+  buildInputs = [
+    wxGTK
+    gtk3
+    sfml
+    fluidsynth
+    curl
+    freeimage
+    ftgl
+    glew
+    lua
+    mpg123
+  ];
+
+  cmakeFlags = [
+    "-DwxWidgets_LIBRARIES=${wxGTK}/lib"
+  ];
+
+  env.NIX_CFLAGS_COMPILE = "-Wno-narrowing";
+
+  meta = with lib; {
+    description = "Doom editor";
+    homepage = "http://slade.mancubus.net/";
+    license = licenses.gpl2Plus;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ abbradar ];
+  };
+}
diff --git a/pkgs/games/doom-ports/slade/git.nix b/pkgs/games/doom-ports/slade/git.nix
new file mode 100644
index 000000000000..1df734af5e00
--- /dev/null
+++ b/pkgs/games/doom-ports/slade/git.nix
@@ -0,0 +1,68 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, cmake
+, pkg-config
+, which
+, zip
+, wxGTK
+, gtk3
+, sfml
+, fluidsynth
+, curl
+, freeimage
+, ftgl
+, glew
+, lua
+, mpg123
+}:
+
+stdenv.mkDerivation rec {
+  pname = "slade";
+  version = "unstable-2022-08-15";
+
+  src = fetchFromGitHub {
+    owner = "sirjuddington";
+    repo = "SLADE";
+    rev = "1a0d25eec54f9ca2eb3667676d93fb0b6b6aea26";
+    sha256 = "sha256-mtaJr4HJbp2UnzwaLq12V69DqPYDmSNqMGiuPpMlznI=";
+  };
+
+  postPatch = lib.optionalString (!stdenv.hostPlatform.isx86) ''
+    sed -i '/-msse/d' src/CMakeLists.txt
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    which
+    zip
+  ];
+
+  buildInputs = [
+    wxGTK
+    gtk3
+    sfml
+    fluidsynth
+    curl
+    freeimage
+    ftgl
+    glew
+    lua
+    mpg123
+  ];
+
+  cmakeFlags = [
+    "-DwxWidgets_LIBRARIES=${wxGTK}/lib"
+  ];
+
+  env.NIX_CFLAGS_COMPILE = "-Wno-narrowing";
+
+  meta = with lib; {
+    description = "Doom editor";
+    homepage = "http://slade.mancubus.net/";
+    license = licenses.gpl2Plus;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ ertes ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index dc1528b4cfe0..ad9eb32b2f58 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6858,18 +6858,6 @@ with pkgs;
 
   sl1-to-photon = python3Packages.callPackage ../applications/misc/sl1-to-photon { };
 
-  slade = callPackage ../applications/misc/slade {
-    wxGTK = wxGTK32.override {
-      withWebKit = true;
-    };
-  };
-
-  sladeUnstable = callPackage ../applications/misc/slade/git.nix {
-    wxGTK = wxGTK32.override {
-      withWebKit = true;
-    };
-  };
-
   drive = callPackage ../applications/networking/drive { };
 
   driftnet = callPackage ../tools/networking/driftnet { };
@@ -35759,6 +35747,18 @@ with pkgs;
 
   shavee = callPackage ../games/doom-ports/shavee { };
 
+  slade = callPackage ../games/doom-ports/slade {
+    wxGTK = wxGTK32.override {
+      withWebKit = true;
+    };
+  };
+
+  sladeUnstable = callPackage ../games/doom-ports/slade/git.nix {
+    wxGTK = wxGTK32.override {
+      withWebKit = true;
+    };
+  };
+
   zandronum = callPackage ../games/doom-ports/zandronum { };
 
   zandronum-server = zandronum.override {
