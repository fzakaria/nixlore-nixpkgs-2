From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] lomiri-api: init at unstable 2022-10-27
Date: Wed, 21 Dec 2022 09:25:57 +0000
Message-ID: <207080.patch.f79db183b9dc@nixpkgs.nixlore.dev>
In-Reply-To: <207080@nixpkgs.nixlore.dev>
References: <207080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207080/commits/f79db183b9dc6b1f61936f1a5756f6dd83d65698
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/lomiri-api/default.nix | 45 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  1 +
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/applications/misc/lomiri-api/default.nix

diff --git a/pkgs/applications/misc/lomiri-api/default.nix b/pkgs/applications/misc/lomiri-api/default.nix
new file mode 100644
index 000000000000..438270d9baed
--- /dev/null
+++ b/pkgs/applications/misc/lomiri-api/default.nix
@@ -0,0 +1,45 @@
+{ lib
+, pkgs
+, stdenv
+, fetchFromGitLab
+, cmake
+, extra-cmake-modules
+, glib
+}:
+
+stdenv.mkDerivation rec {
+  pname = "lomiri-api";
+  version = "unstable-2022-10-27";
+
+  src = fetchFromGitLab {
+    domain = "gitlab.com";
+    owner = "ubports";
+    repo = "development/core/lomiri-api";
+    rev = "b906e5245fe1f4ac6e83e3ff04bd27d68e9d1603";
+    sha256 = "sha256-EVf1fhKB38F/0UyxTeiVWLR7NcX7JWLG7efJD6Zs1y8=";
+  };
+
+  postPatch = ''
+    # Fix broken path found in pc file
+    sed -i "s|/@CMAKE_INSTALL_LIBDIR@|@CMAKE_INSTALL_LIBDIR@|" data/liblomiri-api.pc.in
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    extra-cmake-modules
+  ];
+
+  buildInputs = [
+    glib
+  ];
+
+  cmakeFlags = [ "-DNO_TESTS=ON" ];
+
+  meta = with lib; {
+    description = "Lomiri API library";
+    homepage = "https://gitlab.com/ubports/development/core/lomiri-api";
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [ onny ];
+  };
+
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9e229650df41..a5f2e38fb606 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9321,6 +9321,7 @@ with pkgs;
   loki = callPackage ../development/libraries/loki { stdenv = gcc10StdenvCompat; };
 
   lomiri = libsForQt5.callPackage ../desktops/lomiri { };
+  lomiri-api = callPackage ../desktops/lomiri/core/lomiri-api { };
 
   longview = callPackage ../servers/monitoring/longview { };
 
