From: "mingchuan" <ming@culpring.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] beeref: init at 0.2.0
Date: Sun, 09 Oct 2022 23:33:41 +0000
Message-ID: <195301.patch.d14405d54358@nixpkgs.nixlore.dev>
In-Reply-To: <195301@nixpkgs.nixlore.dev>
References: <195301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195301/commits/d14405d54358df166f4812616bf64b5f89185347
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/beeref/default.nix | 47 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/applications/graphics/beeref/default.nix

diff --git a/pkgs/applications/graphics/beeref/default.nix b/pkgs/applications/graphics/beeref/default.nix
new file mode 100644
index 000000000000..85fc448affb7
--- /dev/null
+++ b/pkgs/applications/graphics/beeref/default.nix
@@ -0,0 +1,47 @@
+{ python39Packages
+, fetchFromGitHub
+, lib
+}:
+
+# Doesn't work with python 3.10 due to behavior change of extension interface.
+# https://github.com/rbreu/beeref/issues/54
+with python39Packages;
+buildPythonApplication rec {
+  pname = "beeref";
+  version = "0.2.0";
+
+  src = fetchFromGitHub {
+    owner = "rbreu";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-zlb+ukPMoahwQTCWq2sq5dQveqLQLtn3pKuq+0AIqho=";
+  };
+
+  prePatch = ''
+    # Relax install dependency requirements
+    substituteInPlace setup.py \
+      --replace "pyQt6>=6.1,<=6.1.1" "pyQt6" \
+      --replace "pyQt6-Qt6>=6.1,<=6.1.1" ""
+  '';
+
+  preCheck = ''
+    export HOME=$TMPDIR
+  '';
+
+  checkInputs = [ httpretty pytest ];
+
+  propagatedBuildInputs = [
+    setuptools
+    pyqt6
+    exif
+    rectangle-packer
+  ];
+
+  meta = with lib; {
+    homepage = "https://beeref.org/";
+    description = "A Simple Reference Image Viewer";
+    license = licenses.gpl3Only;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ sifmelcara ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 383eba56b826..4124a7226acb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4980,6 +4980,8 @@ with pkgs;
   beetsPackages = lib.recurseIntoAttrs (callPackage ../tools/audio/beets { });
   inherit (beetsPackages) beets beets-unstable;
 
+  beeref = qt6Packages.callPackage ../applications/graphics/beeref { };
+
   bento4 = callPackage ../tools/video/bento4 { };
 
   bepasty = callPackage ../tools/misc/bepasty { };
