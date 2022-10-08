From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] python3.pkgs.pyrp3: init at unstable-2022-05-09
Date: Sat, 08 Oct 2022 21:52:08 +0000
Message-ID: <195144.patch.6268b73b793b@nixpkgs.nixlore.dev>
In-Reply-To: <195144@nixpkgs.nixlore.dev>
References: <195144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195144/commits/6268b73b793b5c3ad80c2194a67872fa30aa3280
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyrp3/default.nix          | 55 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 57 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyrp3/default.nix

diff --git a/pkgs/development/python-modules/pyrp3/default.nix b/pkgs/development/python-modules/pyrp3/default.nix
new file mode 100644
index 000000000000..7c674686256a
--- /dev/null
+++ b/pkgs/development/python-modules/pyrp3/default.nix
@@ -0,0 +1,55 @@
+{ lib
+, fetchFromGitHub
+, fetchpatch
+, buildPythonPackage
+, myhdl
+, rpyc
+, cached-property
+, numpy
+}:
+
+buildPythonPackage {
+  pname = "pyrp3";
+  version = "unstable-2022-05-09";
+  # There's no pypi source
+  src = fetchFromGitHub {
+    owner = "linien-org";
+    repo = "pyrp3";
+    rev = "f13da68d825ede3091a082edf99339c5ed736bd2";
+    hash = "sha256-hmPG7jBPUSVnsLZOS0pf2c5gibWx0al0rAso1OTAZ1E=";
+  };
+
+  patches = [
+    # https://github.com/linien-org/pyrp3/pull/2
+    (fetchpatch {
+      name = "fix-libmonitor.so-lookup.patch";
+      url = "https://github.com/doronbehar/pyrp3/commit/87e8df4be676ee52661757e11c0d2bdc3fefa82c.patch";
+      hash = "sha256-1lgfQvKa/5wakjDgfp/CY2Kne36vqK6wnFXGCDKFxzc=";
+    })
+  ];
+  # Install libmonitor.so
+  preInstall = ''
+    python setup.py lib_install --prefix=$out
+  '';
+  # No tests and these try to load libmonitor.so from /
+  doCheck = false;
+  pythonImportsCheck = [
+    "PyRedPitaya"
+    # Imported in ../linien-server/
+    "PyRedPitaya.board"
+  ];
+
+  propagatedBuildInputs = [
+    myhdl
+    rpyc
+    cached-property
+    numpy
+  ];
+
+  meta = with lib; {
+    description = "Python 3 port of PyRedPitaya library providing access to Red Pitaya registers";
+    homepage = "https://github.com/linien-org/pyrp3";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ doronbehar ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index cb5fcc12c15b..813dbf55f4ff 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8384,6 +8384,8 @@ self: super: with self; {
 
   pyradios = callPackage ../development/python-modules/pyradios { };
 
+  pyrp3 = callPackage ../development/python-modules/pyrp3 { };
+
   py-radix = callPackage ../development/python-modules/py-radix { };
 
   pyrainbird = callPackage ../development/python-modules/pyrainbird { };
