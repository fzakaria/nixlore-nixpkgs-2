From: "William Casarin" <jb55@jb55.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.pyfirmata: init at 1.1.0
Date: Mon, 17 May 2021 16:48:44 +0000
Message-ID: <123386.patch.4c44ef65c1d5@nixpkgs.nixlore.dev>
In-Reply-To: <123386@nixpkgs.nixlore.dev>
References: <123386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123386/commits/4c44ef65c1d5a2b0353884a305572888ff0adea0
X-GitHub-Login: jb55
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pyFirmata is a python library for Firmata, a microcontroller protocol.

Firmata can be used to drive arduino boards with python, using standard
firmata firmware.

Signed-off-by: William Casarin <jb55@jb55.com>
Reviewed-by: Matthias Beyer <mail@beyermatthias.de>
Link: https://lists.sr.ht/~andir/nixpkgs-dev/%3C20210515152500.31824-1-jb55@jb55.com%3E
---
 .../python-modules/pyfirmata/default.nix      | 21 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 23 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyfirmata/default.nix

diff --git a/pkgs/development/python-modules/pyfirmata/default.nix b/pkgs/development/python-modules/pyfirmata/default.nix
new file mode 100644
index 000000000000..8ee41349767f
--- /dev/null
+++ b/pkgs/development/python-modules/pyfirmata/default.nix
@@ -0,0 +1,21 @@
+{ lib, pyserial, buildPythonPackage, fetchPypi  }:
+
+buildPythonPackage rec {
+  pname = "pyfirmata";
+  version = "1.1.0";
+
+  src = fetchPypi {
+    inherit version;
+    pname = "pyFirmata";
+    sha256 = "cc180d1b30c85a2bbca62c15fef1b871db048cdcfa80959968356d97bd3ff08e";
+  };
+
+  propagatedBuildInputs = [ pyserial ];
+
+  meta = with lib; {
+    homepage = "https://github.com/tino/pyFirmata";
+    description = "A Python interface for the Firmata protocol";
+    maintainers = with maintainers; [ jb55 ];
+    license = licenses.mit;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f95ecddbe1ad..f4239b5dd7fd 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5611,6 +5611,8 @@ in {
 
   pyfiglet = callPackage ../development/python-modules/pyfiglet { };
 
+  pyfirmata = callPackage ../development/python-modules/pyfirmata { };
+
   pyfnip = callPackage ../development/python-modules/pyfnip { };
 
   pyflakes = callPackage ../development/python-modules/pyflakes { };
