From: "OPNA2608" <christoph.neidahl@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/34] lomiri.cmake-extras: init at unstable 2020-08-17
Date: Mon, 04 Jan 2021 02:49:17 +0000
Message-ID: <108366.patch.e4b22b49cd5a@nixpkgs.nixlore.dev>
In-Reply-To: <108366@nixpkgs.nixlore.dev>
References: <108366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108366/commits/e4b22b49cd5a233bb4a48b893d308ca6867f9428
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/lomiri/cmake-extras/default.nix | 38 +++++++++++++++++++
 pkgs/desktops/lomiri/default.nix              |  8 ++++
 pkgs/top-level/all-packages.nix               |  5 +++
 3 files changed, 51 insertions(+)
 create mode 100644 pkgs/desktops/lomiri/cmake-extras/default.nix
 create mode 100644 pkgs/desktops/lomiri/default.nix

diff --git a/pkgs/desktops/lomiri/cmake-extras/default.nix b/pkgs/desktops/lomiri/cmake-extras/default.nix
new file mode 100644
index 000000000000..5c9df0584fca
--- /dev/null
+++ b/pkgs/desktops/lomiri/cmake-extras/default.nix
@@ -0,0 +1,38 @@
+{ stdenv, fetchFromGitHub, fetchurl
+, cmake, pkg-config, gmock, lcov, gcovr, doxygen, graphviz
+}:
+
+let
+  # https://github.com/ubports/cmake-extras/issues/2#issuecomment-450582679
+  gtestCMake = fetchurl {
+    url = "https://raw.githubusercontent.com/MirServer/mir/eecb7af2ebbdf915344f4d0b6b5dc31cce73b9f9/cmake/FindGtestGmock.cmake";
+    sha256 = "1z8fplpfah071sdy1d9iikymirxrm340n4wbl54cr46s698487pj";
+  };
+in
+stdenv.mkDerivation rec {
+  pname = "cmake-extras-unstable";
+  version = "2020-08-17";
+
+  src = fetchFromGitHub {
+    owner = "ubports";
+    repo = "cmake-extras";
+    rev = "f6b455df21fa483388a79db6366707310d68167e";
+    sha256 = "1z601r7fbik1lzvgz78jcaj99yk2zncics7y7aw453hal33l8mxl";
+  };
+
+  postPatch = ''
+    cp ${gtestCMake} src/GMock/GMockConfig.cmake
+  '';
+
+  nativeBuildInputs = [ cmake ];
+
+  propagatedBuildInputs = [ pkg-config gmock lcov gcovr doxygen graphviz ];
+
+  meta = with stdenv.lib; {
+    description = "A collection of add-ons for the CMake build tool";
+    homepage = "https://gitlab.com/ubports/core/cmake-extras";
+    license = licenses.gpl3Only;
+    maintainers = with maintianers; [ OPNA2608 ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/desktops/lomiri/default.nix b/pkgs/desktops/lomiri/default.nix
new file mode 100644
index 000000000000..addf800e2a48
--- /dev/null
+++ b/pkgs/desktops/lomiri/default.nix
@@ -0,0 +1,8 @@
+{ pkgs, makeScope, libsForQt5
+}:
+
+let
+  packages = self: with self; {
+    cmake-extras = callPackage ./cmake-extras { };
+  };
+in makeScope libsForQt5.newScope packages
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 682496142679..5161fdf25fd1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -26774,6 +26774,11 @@ in
 
   kakasi = callPackage ../tools/text/kakasi { };
 
+  lomiri = recurseIntoAttrs (import ../desktops/lomiri {
+    inherit pkgs libsForQt5;
+    inherit (lib) makeScope;
+  });
+
   lumina = recurseIntoAttrs (callPackage ../desktops/lumina { });
 
   lxqt = recurseIntoAttrs (import ../desktops/lxqt {
