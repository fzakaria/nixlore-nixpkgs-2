From: "Cole Mickens" <cole.mickens@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fluffychat: init at v0.20.0
Date: Fri, 23 Oct 2020 23:47:33 +0000
Message-ID: <101514.patch.820162cc810e@nixpkgs.nixlore.dev>
In-Reply-To: <101514@nixpkgs.nixlore.dev>
References: <101514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101514/commits/820162cc810efcc61fbeab82daad662c47e4ba2c
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../instant-messengers/fluffychat/default.nix | 56 +++++++++++++++++++
 .../fluffychat/metadata.nix                   |  6 ++
 pkgs/top-level/all-packages.nix               |  2 +
 3 files changed, 64 insertions(+)
 create mode 100644 pkgs/applications/networking/instant-messengers/fluffychat/default.nix
 create mode 100644 pkgs/applications/networking/instant-messengers/fluffychat/metadata.nix

diff --git a/pkgs/applications/networking/instant-messengers/fluffychat/default.nix b/pkgs/applications/networking/instant-messengers/fluffychat/default.nix
new file mode 100644
index 000000000000..84d4dd7c886e
--- /dev/null
+++ b/pkgs/applications/networking/instant-messengers/fluffychat/default.nix
@@ -0,0 +1,56 @@
+{ stdenv
+, fetchFromGitLab
+, cmake
+, utillinux
+, ninja
+, pkgconfig
+, gtk3
+, flutter, dart, android-studio
+}:
+
+stdenv.mkDerivation rec {
+  pname = "fluffychat";
+  version = "0.20.0";
+
+  src = fetchFromGitLab {
+    owner = "ChristianPauly";
+    repo = "fluffychat-flutter";
+    rev = "v${version}";
+    sha256 = "sha256-YlUb4zu/Wq1vKW2ZBtxa6UbMJRSe0cBi/F5pwnqe5fE=";
+  };
+
+  sourceRoot = "source/linux";
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+    pkgconfig
+    flutter dart android-studio
+
+    utillinux
+  ];
+
+  buildInputs = [
+    gtk3
+  ];
+}
+
+# see: https://github.com/NixOS/nixpkgs/issues/36759
+# seems related: https://github.com/flutter/flutter/pull/50599
+
+# presumably we'd need to package/import/symlink the flutter sdk?
+
+/*
+error: --- Error --- nix-daemon
+builder for '/nix/store/7nw07dajgxg4v27qyzhrzakpn0bpgin3-fluffychat-6569c16060587353d94ae4e4919440bbf2f05e61.drv' failed with exit code 1; last 10 log lines:
+  CMake Error at flutter/generated_plugins.cmake:13 (add_subdirectory):
+    add_subdirectory given source
+    "flutter/ephemeral/.plugin_symlinks/url_launcher_linux/linux" which is not
+    an existing directory.
+  Call Stack (most recent call first):
+    CMakeLists.txt:59 (include)
+
+
+  -- Configuring incomplete, errors occurred!
+  See also "/build/source/linux/build/CMakeFiles/CMakeOutput.log".
+*/
diff --git a/pkgs/applications/networking/instant-messengers/fluffychat/metadata.nix b/pkgs/applications/networking/instant-messengers/fluffychat/metadata.nix
new file mode 100644
index 000000000000..19ebc861e288
--- /dev/null
+++ b/pkgs/applications/networking/instant-messengers/fluffychat/metadata.nix
@@ -0,0 +1,6 @@
+{
+  repo_git = "https://gitlab.com/ChristianPauly/fluffychat-flutter.git/";
+  branch = "main";
+  rev = "6569c16060587353d94ae4e4919440bbf2f05e61";
+  sha256 = "sha256-Nr50z6leyN6PpM6b5WYXW79T5piQFmQvzH+aNFBoRrE=";
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c74f2249fc89..9ff9412647c2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1038,6 +1038,8 @@ in
 
   fitnesstrax = callPackage ../applications/misc/fitnesstrax/default.nix { };
 
+  fluffychat = callPackage  ../applications/networking/instant-messengers/fluffychat { };
+
   fxlinuxprintutil = callPackage ../tools/misc/fxlinuxprintutil { };
 
   genpass = callPackage ../tools/security/genpass {
