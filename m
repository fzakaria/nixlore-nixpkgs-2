From: "Karl Hallsby" <karl@hallsby.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/16] python.pkgs.fiat: init at dolfin's version
Date: Sun, 07 Feb 2021 04:40:42 +0000
Message-ID: <112262.patch.39e6ac0dc876@nixpkgs.nixlore.dev>
In-Reply-To: <112262@nixpkgs.nixlore.dev>
References: <112262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112262/commits/39e6ac0dc87693907d9531db3107c1f7d732d1bc
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

python.pkgs.fiat: get licenses correct

python.pkgs.fiat: correct licenses
---
 .../python-modules/fiat/default.nix           | 40 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/development/python-modules/fiat/default.nix

diff --git a/pkgs/development/python-modules/fiat/default.nix b/pkgs/development/python-modules/fiat/default.nix
new file mode 100644
index 000000000000..f53fecbcfe29
--- /dev/null
+++ b/pkgs/development/python-modules/fiat/default.nix
@@ -0,0 +1,40 @@
+{ stdenv
+, lib
+, fetchurl
+, python3Packages
+, dolfin
+}:
+
+python3Packages.buildPythonPackage rec {
+  pname = "fiat";
+  inherit (dolfin) version;
+
+  src = fetchurl {
+    url = "https://bitbucket.org/fenics-project/fiat/downloads/fiat-${version}.tar.gz";
+    sha256 = "1sbi0fbr7w9g9ajr565g3njxrc3qydqjy3334vmz5xg0rd3106il";
+  };
+
+  propagatedBuildInputs = with python3Packages; [ numpy six sympy ];
+
+  checkInputs = with python3Packages; [ pytest ];
+
+  preCheck = ''
+    # Workaround pytest 4.6.3 issue.
+    # See: https://bitbucket.org/fenics-project/fiat/pull-requests/59
+    rm test/unit/test_quadrature.py
+    rm test/unit/test_reference_element.py
+    rm test/unit/test_fiat.py
+  '';
+
+  checkPhase = ''
+    runHook preCheck
+    py.test test/unit/
+    runHook postCheck
+  '';
+
+  meta = with lib; {
+    description = "Automatic generation of arbitrary order instances of the Lagrange elements on lines, triangles, and tetrahedra";
+    homepage = "https://fenicsproject.org/";
+    license = with licenses; [ lgpl3Plus ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5f79a16e9d63..ce35f6951021 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2369,6 +2369,8 @@ in {
 
   ffmpeg-progress-yield = callPackage ../development/python-modules/ffmpeg-progress-yield { };
 
+  fiat = callPackage ../development/python-modules/fiat { };
+
   fido2 = callPackage ../development/python-modules/fido2 { };
 
   filebrowser_safe = callPackage ../development/python-modules/filebrowser_safe { };
