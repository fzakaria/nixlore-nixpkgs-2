From: "Evax Software" <contact@evax.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.empyrical: init at 0.5.5
Date: Wed, 04 Nov 2020 06:55:05 +0000
Message-ID: <102721.patch.b3576b20321c@nixpkgs.nixlore.dev>
In-Reply-To: <102721@nixpkgs.nixlore.dev>
References: <102721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102721/commits/b3576b20321c0705a26f65d0c84673e325613391
X-GitHub-Login: evax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/empyrical/default.nix      | 48 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 50 insertions(+)
 create mode 100644 pkgs/development/python-modules/empyrical/default.nix

diff --git a/pkgs/development/python-modules/empyrical/default.nix b/pkgs/development/python-modules/empyrical/default.nix
new file mode 100644
index 000000000000..f4c0caf8e5df
--- /dev/null
+++ b/pkgs/development/python-modules/empyrical/default.nix
@@ -0,0 +1,48 @@
+{ lib
+, stdenv
+, buildPythonPackage
+, fetchFromGitHub
+, isPy27
+, numpy
+, pandas
+, scipy
+, pandas-datareader
+, parameterized
+, python
+}:
+
+buildPythonPackage rec {
+  pname = "empyrical";
+  version = "0.5.5";
+  disabled = isPy27;
+
+  src = fetchFromGitHub {
+    owner = "quantopian";
+    repo = pname;
+    rev = version;
+    sha256 = "1cjplgh7kqqkav1l42r91h1s575xjv68s8awxyf5749wg1jwkfja";
+  };
+
+  # one test is known to fail: https://github.com/quantopian/empyrical/issues/131
+  patchPhase = ''
+    substituteInPlace empyrical/tests/test_perf_attrib.py --replace \
+    "    def test_perf_attrib_simple(self):" \
+    '    @unittest.skip("known to fail")
+        def test_perf_attrib_simple(self):'
+  '';
+
+  propagatedBuildInputs = [ numpy pandas scipy pandas-datareader ];
+
+  checkInputs = [ parameterized ];
+  checkPhase = ''
+    ${python.interpreter} runtests.py
+  '';
+
+  meta = with lib; {
+    description = "Common financial risk metrics";
+    homepage = "https://quantopian.github.io/empyrical/";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ evax ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 30802297181a..e766920f2e1d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2044,6 +2044,8 @@ in {
 
   emoji = callPackage ../development/python-modules/emoji { };
 
+  empyrical = callPackage ../development/python-modules/empyrical { };
+
   enaml = callPackage ../development/python-modules/enaml { };
 
   enamlx = callPackage ../development/python-modules/enamlx { };
