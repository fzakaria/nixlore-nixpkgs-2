From: "OPNA2608" <christoph.neidahl@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/34] lomiri.ubuntu-download-manager: init at unstable 2020-11-11
Date: Mon, 04 Jan 2021 02:49:43 +0000
Message-ID: <108366.patch.a26e088fcafb@nixpkgs.nixlore.dev>
In-Reply-To: <108366@nixpkgs.nixlore.dev>
References: <108366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108366/commits/a26e088fcafb88e2c59b2c74a41bd7d0a2663dc4
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/lomiri/default.nix              |  1 +
 .../ubuntu-download-manager/default.nix       | 42 +++++++++++++++++++
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/desktops/lomiri/ubuntu-download-manager/default.nix

diff --git a/pkgs/desktops/lomiri/default.nix b/pkgs/desktops/lomiri/default.nix
index 9759d4866126..8cb2df8d2b21 100644
--- a/pkgs/desktops/lomiri/default.nix
+++ b/pkgs/desktops/lomiri/default.nix
@@ -23,5 +23,6 @@ let
     deviceinfo = callPackage ./deviceinfo { };
     qdjango = callPackage ./qdjango { };
     libusermetrics = callPackage ./libusermetrics { };
+    ubuntu-download-manager = callPackage ./ubuntu-download-manager { };
   };
 in makeScope libsForQt5.newScope packages
diff --git a/pkgs/desktops/lomiri/ubuntu-download-manager/default.nix b/pkgs/desktops/lomiri/ubuntu-download-manager/default.nix
new file mode 100644
index 000000000000..58b02dbafd97
--- /dev/null
+++ b/pkgs/desktops/lomiri/ubuntu-download-manager/default.nix
@@ -0,0 +1,42 @@
+{ mkDerivation, lib, fetchFromGitHub
+, cmake, cmake-extras, xvfb_run, dbus-test-runner
+, qtbase, boost, glog, libnih
+}:
+
+mkDerivation rec {
+  pname = "ubuntu-download-manager-unstable";
+  version = "2020-11-11";
+
+  src = fetchFromGitHub {
+    owner = "ubports";
+    repo = "ubuntu-download-manager";
+    rev = "4f5aafc91126b03c101061fa1d7b85f49add67d8";
+    sha256 = "0qs6islq4n6w64qvv8zd2pv58wj8mn8v6kxp404y1bi8nsaz3dg0";
+  };
+
+  postPatch = ''
+    for cmakeFile in src/{up,down}loads/daemon/CMakeLists.txt; do
+      substituteInPlace "$cmakeFile" \
+        --replace "/usr" "$out" \
+        --replace "/etc" "$out/etc"
+    done
+  '';
+
+  nativeBuildInputs = [ cmake cmake-extras xvfb_run dbus-test-runner ];
+
+  buildInputs = [ qtbase boost glog libnih ];
+
+  cmakeFlags = [
+    "-DCMAKE_CXX_FLAGS=-Wno-error=deprecated-declarations"
+  ];
+
+  postInstall = "mv $out/lib{exec,}/pkgconfig";
+
+  meta = with lib; {
+    description = "A daemon that offers a DBus API to perform downloads";
+    homepage = "https://launchpad.net/ubuntu-download-manager";
+    license = licenses.lgpl3Only;
+    maintainers = with maintainers; [ OPNA2608 ];
+    platforms = platforms.linux;
+  };
+}
