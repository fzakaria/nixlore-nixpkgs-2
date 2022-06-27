From: "AndersonTorres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/24] nnn: move to applications/file-managers
Date: Mon, 27 Jun 2022 03:18:02 +0000
Message-ID: <179279.patch.39a9ea7f5e9a@nixpkgs.nixlore.dev>
In-Reply-To: <179279@nixpkgs.nixlore.dev>
References: <179279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179279/commits/39a9ea7f5e9a914a2e83f5805b87671c27fb5694
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../file-managers/nnn/default.nix             | 60 +++++++++++++++++++
 pkgs/applications/misc/nnn/default.nix        | 60 -------------------
 pkgs/top-level/all-packages.nix               |  2 +-
 3 files changed, 61 insertions(+), 61 deletions(-)
 create mode 100644 pkgs/applications/file-managers/nnn/default.nix
 delete mode 100644 pkgs/applications/misc/nnn/default.nix

diff --git a/pkgs/applications/file-managers/nnn/default.nix b/pkgs/applications/file-managers/nnn/default.nix
new file mode 100644
index 000000000000..87c43628c4f0
--- /dev/null
+++ b/pkgs/applications/file-managers/nnn/default.nix
@@ -0,0 +1,60 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, installShellFiles
+, makeWrapper
+, pkg-config
+, file
+, ncurses
+, readline
+, which
+# options
+, conf ? null
+, withIcons ? false
+, withNerdIcons ? false
+}:
+
+# Mutually exclusive options
+assert withIcons -> withNerdIcons == false;
+assert withNerdIcons -> withIcons == false;
+
+stdenv.mkDerivation rec {
+  pname = "nnn";
+  version = "4.5";
+
+  src = fetchFromGitHub {
+    owner = "jarun";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-uToAgWpGaTPTMYJh1D0xgvE23GSIshv1OBlWxXI07Mk=";
+  };
+
+  configFile = lib.optionalString (conf != null) (builtins.toFile "nnn.h" conf);
+  preBuild = lib.optionalString (conf != null) "cp ${configFile} src/nnn.h";
+
+  nativeBuildInputs = [ installShellFiles makeWrapper pkg-config ];
+  buildInputs = [ readline ncurses ];
+
+  makeFlags = [ "PREFIX=${placeholder "out"}" ]
+    ++ lib.optional withIcons [ "O_ICONS=1" ]
+    ++ lib.optional withNerdIcons [ "O_NERD=1" ];
+
+  binPath = lib.makeBinPath [ file which ];
+
+  postInstall = ''
+    installShellCompletion --bash --name nnn.bash misc/auto-completion/bash/nnn-completion.bash
+    installShellCompletion --fish misc/auto-completion/fish/nnn.fish
+    installShellCompletion --zsh misc/auto-completion/zsh/_nnn
+
+    wrapProgram $out/bin/nnn --prefix PATH : "$binPath"
+  '';
+
+  meta = with lib; {
+    description = "Small ncurses-based file browser forked from noice";
+    homepage = "https://github.com/jarun/nnn";
+    changelog = "https://github.com/jarun/nnn/blob/v${version}/CHANGELOG";
+    license = licenses.bsd2;
+    platforms = platforms.all;
+    maintainers = with maintainers; [ jfrankenau Br1ght0ne ];
+  };
+}
diff --git a/pkgs/applications/misc/nnn/default.nix b/pkgs/applications/misc/nnn/default.nix
deleted file mode 100644
index 87c43628c4f0..000000000000
--- a/pkgs/applications/misc/nnn/default.nix
+++ /dev/null
@@ -1,60 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, installShellFiles
-, makeWrapper
-, pkg-config
-, file
-, ncurses
-, readline
-, which
-# options
-, conf ? null
-, withIcons ? false
-, withNerdIcons ? false
-}:
-
-# Mutually exclusive options
-assert withIcons -> withNerdIcons == false;
-assert withNerdIcons -> withIcons == false;
-
-stdenv.mkDerivation rec {
-  pname = "nnn";
-  version = "4.5";
-
-  src = fetchFromGitHub {
-    owner = "jarun";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "sha256-uToAgWpGaTPTMYJh1D0xgvE23GSIshv1OBlWxXI07Mk=";
-  };
-
-  configFile = lib.optionalString (conf != null) (builtins.toFile "nnn.h" conf);
-  preBuild = lib.optionalString (conf != null) "cp ${configFile} src/nnn.h";
-
-  nativeBuildInputs = [ installShellFiles makeWrapper pkg-config ];
-  buildInputs = [ readline ncurses ];
-
-  makeFlags = [ "PREFIX=${placeholder "out"}" ]
-    ++ lib.optional withIcons [ "O_ICONS=1" ]
-    ++ lib.optional withNerdIcons [ "O_NERD=1" ];
-
-  binPath = lib.makeBinPath [ file which ];
-
-  postInstall = ''
-    installShellCompletion --bash --name nnn.bash misc/auto-completion/bash/nnn-completion.bash
-    installShellCompletion --fish misc/auto-completion/fish/nnn.fish
-    installShellCompletion --zsh misc/auto-completion/zsh/_nnn
-
-    wrapProgram $out/bin/nnn --prefix PATH : "$binPath"
-  '';
-
-  meta = with lib; {
-    description = "Small ncurses-based file browser forked from noice";
-    homepage = "https://github.com/jarun/nnn";
-    changelog = "https://github.com/jarun/nnn/blob/v${version}/CHANGELOG";
-    license = licenses.bsd2;
-    platforms = platforms.all;
-    maintainers = with maintainers; [ jfrankenau Br1ght0ne ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e19f2073c8e6..d05f62a1de60 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8900,7 +8900,7 @@ with pkgs;
 
   nmapsi4 = libsForQt5.callPackage ../tools/security/nmap/qt.nix { };
 
-  nnn = callPackage ../applications/misc/nnn { };
+  nnn = callPackage ../applications/file-managers/nnn { };
 
   sfm = callPackage ../applications/file-managers/sfm { };
 
