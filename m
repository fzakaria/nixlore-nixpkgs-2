From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] logica: init at 1.3.13
Date: Sun, 02 May 2021 04:06:02 +0000
Message-ID: <121469.patch.af3ae7eff5cc@nixpkgs.nixlore.dev>
In-Reply-To: <121469@nixpkgs.nixlore.dev>
References: <121469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121469/commits/af3ae7eff5ccfdb93ef4d965f27702de030a2b74
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/logic/logica/default.nix          | 33 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/applications/science/logic/logica/default.nix

diff --git a/pkgs/applications/science/logic/logica/default.nix b/pkgs/applications/science/logic/logica/default.nix
new file mode 100644
index 000000000000..1bd43aaf35fd
--- /dev/null
+++ b/pkgs/applications/science/logic/logica/default.nix
@@ -0,0 +1,33 @@
+{ lib, buildPythonApplication, python, fetchPypi, isPy27 }:
+
+buildPythonApplication rec {
+  pname = "logica";
+  version = "1.3.13";
+
+  disabled = isPy27;
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "72c764fa5c20ee280af7386e739be2430c67832da59f12aa458bdca491866de1";
+  };
+
+  # PyPI tarball doesn't ship README.md
+  postPatch = ''
+    touch logica/README.md
+  '';
+
+  checkPhase = ''
+    ${python.interpreter} logica/run_all_tests.py
+  '';
+
+  # PyPI tarball doesn't ship all the tests files, and upstream repository does
+  # not have a setup.py
+  doCheck = false;
+
+  meta = with lib; {
+    homepage = "https://logica.dev/";
+    description = "A logic programming language that compiles to StandardSQL and runs on Google BigQuery";
+    license = licenses.asl20;
+    maintainers = [ maintainers.marsam ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1fe5d1cb6ae4..3888307dc064 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -29325,6 +29325,8 @@ in
 
   leo3-bin = callPackage ../applications/science/logic/leo3/binary.nix {};
 
+  logica = python3.pkgs.callPackage ../applications/science/logic/logica {};
+
   logisim = callPackage ../applications/science/logic/logisim {};
 
   ltl2ba = callPackage ../applications/science/logic/ltl2ba {};
