From: "OPNA2608" <christoph.neidahl@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/34] lomiri.url-dispatcher: init at unstable 2020-09-25
Date: Mon, 04 Jan 2021 02:49:36 +0000
Message-ID: <108366.patch.d536c5f787c3@nixpkgs.nixlore.dev>
In-Reply-To: <108366@nixpkgs.nixlore.dev>
References: <108366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108366/commits/d536c5f787c3751fb25fcd87dccbbebf873dbbcc
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/lomiri/default.nix              |  1 +
 .../lomiri/url-dispatcher/default.nix         | 55 +++++++++++++++++++
 2 files changed, 56 insertions(+)
 create mode 100644 pkgs/desktops/lomiri/url-dispatcher/default.nix

diff --git a/pkgs/desktops/lomiri/default.nix b/pkgs/desktops/lomiri/default.nix
index 6f15692bd22f..353d0c6c9a8b 100644
--- a/pkgs/desktops/lomiri/default.nix
+++ b/pkgs/desktops/lomiri/default.nix
@@ -16,5 +16,6 @@ let
     dbus-cpp = callPackage ./dbus-cpp { };
     trust-store = callPackage ./trust-store { };
     system-settings = callPackage ./system-settings { };
+    url-dispatcher = callPackage ./url-dispatcher{ };
   };
 in makeScope libsForQt5.newScope packages
diff --git a/pkgs/desktops/lomiri/url-dispatcher/default.nix b/pkgs/desktops/lomiri/url-dispatcher/default.nix
new file mode 100644
index 000000000000..1f5a501bd003
--- /dev/null
+++ b/pkgs/desktops/lomiri/url-dispatcher/default.nix
@@ -0,0 +1,55 @@
+{ stdenv, fetchFromGitHub
+, cmake, cmake-extras, intltool, python3
+, ubuntu-app-launch, glib, mir_1, json-glib, dbus-test-runner, sqlite, libapparmor, dbus
+}:
+
+stdenv.mkDerivation rec {
+  pname = "url-dispatcher-unstable";
+  version = "2020-09-25";
+
+  src = fetchFromGitHub {
+    owner = "ubports";
+    repo = "url-dispatcher";
+    rev = "58a498dbd19e46f3baa17629bb8b56be860cb738";
+    sha256 = "1hajhjncmdpdyn0phfspkafcnwr8ksxiyz1c778f9pwhp20c9sh4";
+  };
+
+  # patches = [
+  #   ../patches/url-dispatcher/0001-Remove-coverage-report.patch
+  #   ../patches/url-dispatcher/0002-Use-pkg-config-for-GTest.patch
+  # ];
+
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace "--variable interfaces_dir" "--define-variable datadir=$out/etc --variable interfaces_dir"
+    substituteInPlace data/CMakeLists.txt \
+      --replace "/usr" "$out"
+    substituteInPlace tests/CMakeLists.txt \
+      --replace '$''\{GMOCK_LIBRARIES}' '$''\{GTEST_BOTH_LIBRARIES} $''\{GMOCK_LIBRARIES}'
+    substituteInPlace tests/url_dispatcher_testability/CMakeLists.txt \
+      --replace 'python3 -c "from distutils.sysconfig import get_python_lib; print(get_python_lib())"' 'echo "${placeholder "out"}/${python3.sitePackages}"'
+  '';
+
+  nativeBuildInputs = [
+    cmake cmake-extras intltool
+  ];
+
+  buildInputs = [ ubuntu-app-launch glib mir_1 json-glib dbus-test-runner sqlite libapparmor dbus ];
+
+  cmakeFlags = [
+    "-DCMAKE_CXX_FLAGS=-Wno-error=deprecated-declarations"
+  ];
+
+  meta = with stdenv.lib; {
+    description = "Service to allow sending of URLs and get handlers started";
+    longDescription = ''
+      Allows applications to request a URL to be opened and handled by another
+      process without seeing the list of other applications on the system or
+      starting them inside its own Application Confinement.
+    '';
+    homepage = "https://launchpad.net/url-dispatcher";
+    license = licenses.lgpl3Only;
+    maintainers = with maintainers; [ OPNA2608 ];
+    platforms = platforms.linux;
+  };
+}
