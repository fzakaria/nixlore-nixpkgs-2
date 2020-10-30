From: "Arthus" <arthus@gfz-potsdam.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.numdifftools: init at 0.9.39
Date: Fri, 30 Oct 2020 13:15:05 +0000
Message-ID: <102151.patch.4d2fc9ce4052@nixpkgs.nixlore.dev>
In-Reply-To: <102151@nixpkgs.nixlore.dev>
References: <102151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102151/commits/4d2fc9ce4052385a44eb3729e9d04dbd5b5195c8
X-GitHub-Login: arthus701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/numdifftools/default.nix   | 38 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/development/python-modules/numdifftools/default.nix

diff --git a/pkgs/development/python-modules/numdifftools/default.nix b/pkgs/development/python-modules/numdifftools/default.nix
new file mode 100644
index 000000000000..a9f6350e9310
--- /dev/null
+++ b/pkgs/development/python-modules/numdifftools/default.nix
@@ -0,0 +1,38 @@
+{ buildPythonPackage
+, lib
+, pytestpep8
+, pytestrunner
+, fetchPypi
+, numpy
+, scipy
+, statsmodels
+, algopy
+, hypothesis
+, line_profiler
+, pytestCheckHook
+}:
+
+buildPythonPackage rec {
+  pname = "numdifftools";
+  version = "0.9.39";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1b1l8kpsw7qbxykcd0zl7gizvb36ij2fpxj4r937r6b56v2paz12";
+  };
+
+  # Required to build
+  buildInputs = [ pytestrunner ];
+
+  propagatedBuildInputs = [ numpy scipy algopy statsmodels ];
+
+  checkInputs = [ hypothesis pytestpep8 line_profiler pytestCheckHook ];
+
+  meta = with lib; {
+    description = "Solves automatic numerical differentiation problems in one or more variables";
+    maintainers = with maintainers; [ arthus ];
+    homepage = "https://github.com/pbrod/numdifftools/";
+    platforms = platforms.linux;
+    license = licenses.bsd3;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 37bb0c6ab269..6528518aff04 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4123,6 +4123,8 @@ in {
 
   numcodecs = callPackage ../development/python-modules/numcodecs { inherit (pkgs) gcc8; };
 
+  numdifftools = callPackage ../development/python-modules/numdifftools { };
+
   numericalunits = callPackage ../development/python-modules/numericalunits { };
 
   numexpr = callPackage ../development/python-modules/numexpr { };
