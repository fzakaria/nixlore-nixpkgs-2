From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.pyld: normalise attr
Date: Wed, 22 Jun 2022 21:19:33 +0000
Message-ID: <178638.patch.adaaa3f49cb0@nixpkgs.nixlore.dev>
In-Reply-To: <178638@nixpkgs.nixlore.dev>
References: <178638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178638/commits/adaaa3f49cb0efa9d4a76bb8d8cbaead50606eb6
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/PyLD/default.nix           | 57 -------------------
 .../python-modules/pyld/default.nix           | 57 +++++++++++++++++++
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 +-
 4 files changed, 59 insertions(+), 58 deletions(-)
 delete mode 100644 pkgs/development/python-modules/PyLD/default.nix
 create mode 100644 pkgs/development/python-modules/pyld/default.nix

diff --git a/pkgs/development/python-modules/PyLD/default.nix b/pkgs/development/python-modules/PyLD/default.nix
deleted file mode 100644
index 5a4741a730ac..000000000000
--- a/pkgs/development/python-modules/PyLD/default.nix
+++ /dev/null
@@ -1,57 +0,0 @@
-{ lib, buildPythonPackage, fetchFromGitHub, python, requests, gnugrep }:
-
-let
-
-  json-ld = fetchFromGitHub {
-    owner = "json-ld";
-    repo = "json-ld.org";
-    rev = "843a70e4523d7cd2a4d3f5325586e726eb1b123f";
-    sha256 = "05j0nq6vafclyypxjj30iw898ig0m32nvz0rjdlslx6lawkiwb2a";
-  };
-
-  normalization = fetchFromGitHub {
-    owner = "json-ld";
-    repo = "normalization";
-    rev = "aceeaf224b64d6880189d795bd99c3ffadb5d79e";
-    sha256 = "125q5rllfm8vg9mz8hn7bhvhv2vqpd86kx2kxlk84smh33l8kbyl";
-  };
-
-in
-
-buildPythonPackage rec {
-  pname = "pyld";
-  version = "1.0.5";
-
-  src = fetchFromGitHub {
-    owner = "digitalbazaar";
-    repo = pname;
-    rev = version;
-    sha256 = "0z2vkllw8bvzxripwb6l757r7av5qwhzsiy4061gmlhq8z8gq961";
-  };
-
-  propagatedBuildInputs = [ requests ];
-
-  # Unfortunately PyLD does not pass all testcases in the JSON-LD corpus. We
-  # check for at least a minimum amount of successful tests so we know it's not
-  # getting worse, at least.
-  checkPhase = ''
-    ok_min=401
-
-    if ! ${python.interpreter} tests/runtests.py -d ${json-ld}/test-suite 2>&1 | tee test.out; then
-      ok_count=$(${gnugrep}/bin/grep -F '... ok' test.out | wc -l)
-      if [[ $ok_count -lt $ok_min ]]; then
-        echo "Less than $ok_min tests passed ($ok_count). Failing the build."
-        exit 1
-      fi
-    fi
-
-    ${python.interpreter} tests/runtests.py -d ${normalization}/tests
-  '';
-
-  meta = with lib; {
-    description = "Python implementation of the JSON-LD API";
-    homepage = "https://github.com/digitalbazaar/pyld";
-    license = licenses.bsd3;
-    maintainers = with maintainers; [ apeschar ];
-  };
-}
diff --git a/pkgs/development/python-modules/pyld/default.nix b/pkgs/development/python-modules/pyld/default.nix
new file mode 100644
index 000000000000..464065cbc175
--- /dev/null
+++ b/pkgs/development/python-modules/pyld/default.nix
@@ -0,0 +1,57 @@
+{ lib, buildPythonPackage, fetchFromGitHub, python, requests }:
+
+let
+
+  json-ld = fetchFromGitHub {
+    owner = "json-ld";
+    repo = "json-ld.org";
+    rev = "843a70e4523d7cd2a4d3f5325586e726eb1b123f";
+    sha256 = "05j0nq6vafclyypxjj30iw898ig0m32nvz0rjdlslx6lawkiwb2a";
+  };
+
+  normalization = fetchFromGitHub {
+    owner = "json-ld";
+    repo = "normalization";
+    rev = "aceeaf224b64d6880189d795bd99c3ffadb5d79e";
+    sha256 = "125q5rllfm8vg9mz8hn7bhvhv2vqpd86kx2kxlk84smh33l8kbyl";
+  };
+
+in
+
+buildPythonPackage rec {
+  pname = "pyld";
+  version = "1.0.5";
+
+  src = fetchFromGitHub {
+    owner = "digitalbazaar";
+    repo = pname;
+    rev = version;
+    sha256 = "0z2vkllw8bvzxripwb6l757r7av5qwhzsiy4061gmlhq8z8gq961";
+  };
+
+  propagatedBuildInputs = [ requests ];
+
+  # Unfortunately PyLD does not pass all testcases in the JSON-LD corpus. We
+  # check for at least a minimum amount of successful tests so we know it's not
+  # getting worse, at least.
+  checkPhase = ''
+    ok_min=401
+
+    if ! ${python.interpreter} tests/runtests.py -d ${json-ld}/test-suite 2>&1 | tee test.out; then
+      ok_count=$(grep -F '... ok' test.out | wc -l)
+      if [[ $ok_count -lt $ok_min ]]; then
+        echo "Less than $ok_min tests passed ($ok_count). Failing the build."
+        exit 1
+      fi
+    fi
+
+    ${python.interpreter} tests/runtests.py -d ${normalization}/tests
+  '';
+
+  meta = with lib; {
+    description = "Python implementation of the JSON-LD API";
+    homepage = "https://github.com/digitalbazaar/pyld";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ apeschar ];
+  };
+}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 04f93fd015e9..8fd557ce60a6 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -117,6 +117,7 @@ mapAliases ({
   pycryptodome-test-vectors = throw "pycryptodome-test-vectors has been removed because it is an internal package to pycryptodome"; # added 2022-05-28
   pyialarmxr = pyialarmxr-homeassistant; # added 2022-06-07
   pylibgen = throw "pylibgen is unmaintained upstreamed, and removed from nixpkgs"; # added 2020-06-20
+  PyLD = pyld; # added 2022-06-22
   pymc3 = pymc; # added 2022-06-05, module was rename starting with 4.0.0
   pymssql = throw "pymssql has been abandoned upstream."; # added 2020-05-04
   pyreadability = readability-lxml; # added 2022-05-24
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9ffa21b26996..516a307b894e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7557,7 +7557,7 @@ in {
 
   pylaunches = callPackage ../development/python-modules/pylaunches { };
 
-  PyLD = callPackage ../development/python-modules/PyLD { };
+  pyld = callPackage ../development/python-modules/pyld { };
 
   pylev = callPackage ../development/python-modules/pylev { };
 
