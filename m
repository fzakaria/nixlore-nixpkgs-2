From: "OPNA2608" <christoph.neidahl@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/34] lomiri.unity-api: init at unstable 2020-10-16
Date: Mon, 04 Jan 2021 02:49:25 +0000
Message-ID: <108366.patch.7d2352cac3f2@nixpkgs.nixlore.dev>
In-Reply-To: <108366@nixpkgs.nixlore.dev>
References: <108366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108366/commits/7d2352cac3f27cdf5478e0c0df54a28ec1535d49
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/lomiri/default.nix           |  1 +
 pkgs/desktops/lomiri/unity-api/default.nix | 38 ++++++++++++++++++++++
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/desktops/lomiri/unity-api/default.nix

diff --git a/pkgs/desktops/lomiri/default.nix b/pkgs/desktops/lomiri/default.nix
index 807ffcf2c7c5..cf1c014b1848 100644
--- a/pkgs/desktops/lomiri/default.nix
+++ b/pkgs/desktops/lomiri/default.nix
@@ -5,5 +5,6 @@ let
   packages = self: with self; {
     cmake-extras = callPackage ./cmake-extras { };
     libqtdbustest = callPackage ./libqtdbustest { };
+    unity-api = callPackage ./unity-api { };
   };
 in makeScope libsForQt5.newScope packages
diff --git a/pkgs/desktops/lomiri/unity-api/default.nix b/pkgs/desktops/lomiri/unity-api/default.nix
new file mode 100644
index 000000000000..1986fce5a9ea
--- /dev/null
+++ b/pkgs/desktops/lomiri/unity-api/default.nix
@@ -0,0 +1,38 @@
+{ mkDerivation, lib, fetchFromGitHub
+, cmake, cmake-extras, libqtdbustest, qtbase, qtquickcontrols2
+, glib
+}:
+
+mkDerivation rec {
+  pname = "unity-api-unstable";
+  version = "2020-10-16";
+
+  src = fetchFromGitHub {
+    owner = "ubports";
+    repo = "unity-api";
+    # current branch to follow is "xenial_-_qt-5-12"
+    rev = "d297a7602bb35ff28629022a570b41d40e06be8f";
+    sha256 = "02mqylhmkmph5bs0szk0sfa12lksn16czvv5x9989ga07ak5rzbb";
+  };
+
+  postPatch = ''
+    substituteInPlace data/libunity-api.pc.in \
+      --replace '@CMAKE_INSTALL_LIBDIR@' 'lib'
+    substituteInPlace CMakeLists.txt \
+      --replace 'SHELL_PLUGINDIR ''\${CMAKE_INSTALL_LIBDIR}' 'SHELL_PLUGINDIR lib'
+  '';
+
+  nativeBuildInputs = [ cmake cmake-extras libqtdbustest qtbase qtquickcontrols2 ];
+
+  buildInputs = [ glib ];
+
+  outputs = [ "out" "dev" "doc" ];
+
+  meta = with lib; {
+    description = "API for Unity shell integration";
+    homepage = "https://github.com/ubports/unity-api";
+    license = licenses.lgpl3Only;
+    maintainers = with maintainers; [ OPNA2608 ];
+    platforms = platforms.linux;
+  };
+}
