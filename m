From: "OPNA2608" <christoph.neidahl@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/34] lomiri.libusermetrics: init at unstable 2019-01-01
Date: Mon, 04 Jan 2021 02:49:42 +0000
Message-ID: <108366.patch.7d782633cbc4@nixpkgs.nixlore.dev>
In-Reply-To: <108366@nixpkgs.nixlore.dev>
References: <108366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108366/commits/7d782633cbc4b4fe77f7e8afa959c30bce8d9a40
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/lomiri/default.nix              |  1 +
 .../lomiri/libusermetrics/default.nix         | 54 +++++++++++++++++++
 2 files changed, 55 insertions(+)
 create mode 100644 pkgs/desktops/lomiri/libusermetrics/default.nix

diff --git a/pkgs/desktops/lomiri/default.nix b/pkgs/desktops/lomiri/default.nix
index 6ff975a65e44..9759d4866126 100644
--- a/pkgs/desktops/lomiri/default.nix
+++ b/pkgs/desktops/lomiri/default.nix
@@ -22,5 +22,6 @@ let
     indicator-network = callPackage ./indicator-network { };
     deviceinfo = callPackage ./deviceinfo { };
     qdjango = callPackage ./qdjango { };
+    libusermetrics = callPackage ./libusermetrics { };
   };
 in makeScope libsForQt5.newScope packages
diff --git a/pkgs/desktops/lomiri/libusermetrics/default.nix b/pkgs/desktops/lomiri/libusermetrics/default.nix
new file mode 100644
index 000000000000..c9ebd232a264
--- /dev/null
+++ b/pkgs/desktops/lomiri/libusermetrics/default.nix
@@ -0,0 +1,54 @@
+{ mkDerivation, lib, fetchFromGitHub
+, cmake, cmake-extras, intltool
+, qtbase, qtxmlpatterns, libapparmor, gsettings-qt, click, qdjango, libqtdbustest
+# click-ubuntu dependencies
+, json-glib
+}:
+
+mkDerivation rec {
+  pname = "libusermetrics-unstable";
+  version = "2019-01-01";
+
+  src = fetchFromGitHub {
+    owner = "ubports";
+    repo = "libusermetrics";
+    rev = "ed7dd5d3fb5b01c345f942561008c4ca86568b34";
+    sha256 = "051wal8bhd0ww0zspiid5j5z4nfdjyrl8xj673qy59iax3s15xbs";
+  };
+
+  postPatch = ''
+    substituteInPlace data/CMakeLists.txt \
+      --replace "/etc" "$out/etc"
+  '';
+
+  nativeBuildInputs = [ cmake cmake-extras intltool ];
+
+  buildInputs = [ qtbase qtxmlpatterns libapparmor gsettings-qt click qdjango libqtdbustest json-glib ];
+
+  # TODO can't find click pkg-config dependencies?
+  NIX_CFLAGS_COMPILE = [
+    "-isystem ${json-glib.dev}/include/json-glib-1.0"
+  ];
+
+  cmakeFlags = [ "-DGSETTINGS_LOCALINSTALL=ON" ];
+
+  meta = with lib; {
+    description = "Library for exporting anonymous metrics about users";
+    longDescription = ''
+      Libusermetrics enables apps to locally store interesting numerical data for
+      later presentation. For example in the Ubuntu Greeter "flower" infographic.
+
+      * All data is stored locally in /var/usermetrics/.
+      * No data is centrally collected via a web-service or otherwise, and no data is
+        sent over the internet.
+
+      The only data that can be stored is numerical, for example "number of e-mails"
+      or "number of pictures taken". No personally identifying information is stored
+      using this library.
+    '';
+    homepage = "https://launchpad.net/libusermetrics";
+    license = with licenses; [ lgpl3Only lgpl21Only gpl3Only ];
+    maintainers = with maintainers; [ OPNA2608 ];
+    platforms = platforms.linux;
+  };
+}
