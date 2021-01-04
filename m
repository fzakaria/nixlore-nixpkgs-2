From: "OPNA2608" <christoph.neidahl@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/34] lomiri.dbus-test-runner: init at unstable 2019-01-09
Date: Mon, 04 Jan 2021 02:49:27 +0000
Message-ID: <108366.patch.2fc11a4ac05f@nixpkgs.nixlore.dev>
In-Reply-To: <108366@nixpkgs.nixlore.dev>
References: <108366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108366/commits/2fc11a4ac05f5fc0a5beff8e5556d5f6dff89f07
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../lomiri/dbus-test-runner/default.nix       | 30 +++++++++++++++++++
 pkgs/desktops/lomiri/default.nix              |  1 +
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/desktops/lomiri/dbus-test-runner/default.nix

diff --git a/pkgs/desktops/lomiri/dbus-test-runner/default.nix b/pkgs/desktops/lomiri/dbus-test-runner/default.nix
new file mode 100644
index 000000000000..687a2cef6a72
--- /dev/null
+++ b/pkgs/desktops/lomiri/dbus-test-runner/default.nix
@@ -0,0 +1,30 @@
+{ stdenv, fetchFromGitHub
+, autoreconfHook, gnome3, intltool, pkg-config, bustle
+, glib, dbus-glib
+}:
+
+stdenv.mkDerivation rec {
+  pname = "dbus-test-runner-unstable";
+  version = "2019-01-09";
+
+  src = fetchFromGitHub {
+    owner = "ubports";
+    repo = "dbus-test-runner";
+    rev = "86d63d119566974bd841cacd3202599b3b1a845d";
+    sha256 = "08696ab8ldi22s9ch030sdyzp3m8llszcvhm6span41h782708lm";
+  };
+
+  # TODO better fix?
+  postPatch = ''
+    for Werrorfile in {src,libdbustest,tests}/Makefile.am; do
+      substituteInPlace $Werrorfile \
+        --replace "-Werror" ""
+    done
+  '';
+
+  enableParallelBuilding = true;
+
+  nativeBuildInputs = [ autoreconfHook gnome3.gnome-common intltool pkg-config bustle ];
+
+  buildInputs = [ glib dbus-glib ];
+}
diff --git a/pkgs/desktops/lomiri/default.nix b/pkgs/desktops/lomiri/default.nix
index da97dbdf0b79..c826cbefadd3 100644
--- a/pkgs/desktops/lomiri/default.nix
+++ b/pkgs/desktops/lomiri/default.nix
@@ -7,5 +7,6 @@ let
     libqtdbustest = callPackage ./libqtdbustest { };
     unity-api = callPackage ./unity-api { };
     geonames = callPackage ./geonames { };
+    dbus-test-runner = callPackage ./dbus-test-runner{ };
   };
 in makeScope libsForQt5.newScope packages
