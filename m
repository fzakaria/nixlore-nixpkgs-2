From: "freezeboy" <freezeboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] python3Packages.halo: init at 0.0.31
Date: Sat, 14 Nov 2020 21:10:10 +0000
Message-ID: <103841.patch.87bd7a5ed86e@nixpkgs.nixlore.dev>
In-Reply-To: <103841@nixpkgs.nixlore.dev>
References: <103841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103841/commits/87bd7a5ed86e7070cae2fe7e3c46c45b0324fcc2
X-GitHub-Login: freezeboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 99e71b7125142fe33655cffe6b1a3ccf9b95e2a1)
---
 .../python-modules/halo/default.nix           | 24 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/development/python-modules/halo/default.nix

diff --git a/pkgs/development/python-modules/halo/default.nix b/pkgs/development/python-modules/halo/default.nix
new file mode 100644
index 000000000000..84cb89fd0cb4
--- /dev/null
+++ b/pkgs/development/python-modules/halo/default.nix
@@ -0,0 +1,24 @@
+{ lib, fetchPypi, buildPythonPackage, colorama, spinners }:
+
+buildPythonPackage rec {
+  pname = "halo";
+  version = "0.0.31";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "e2ejUh7pHVO3FS1O40UoEeHSpjIZdRN3Yus9cAY8ydY=";
+  };
+
+  propagatedBuildInputs = [ colorama spinners ];
+
+  # tries to use /homeless-shelter to mimic container usage, etc
+  doCheck = false;
+
+  meta = with lib; {
+    description = "Python API for Paperspace Cloud";
+    homepage    = "https://paperspace.com";
+    license     = licenses.isc;
+    platforms   = platforms.unix;
+    maintainers = with maintainers; [ freezeboy ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4d78b3e84705..0c794bfba58f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2723,6 +2723,8 @@ in {
 
   ha-ffmpeg = callPackage ../development/python-modules/ha-ffmpeg { };
 
+  halo = callPackage ../development/python-modules/halo { };
+
   handout = callPackage ../development/python-modules/handout { };
 
   HAP-python = callPackage ../development/python-modules/HAP-python { };
