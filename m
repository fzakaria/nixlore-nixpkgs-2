From: "Akshat Agarwal" <humancalico@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cve-bin-tool: unstable-2021-04-15 -> 2.2.1
Date: Mon, 20 Sep 2021 21:04:38 +0000
Message-ID: <138750.patch.0c5c9f42f7f3@nixpkgs.nixlore.dev>
In-Reply-To: <138750@nixpkgs.nixlore.dev>
References: <138750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138750/commits/0c5c9f42f7f366eb093454245a3b71b0ad57268c
X-GitHub-Login: akshatagarwl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* move cve-bin-tool from development/python-modules to tools/security

Co-authored-by: r-burns <52847440+r-burns@users.noreply.github.com>
---
 .../python-modules/cve-bin-tool/default.nix   | 83 ------------------
 pkgs/tools/security/cve-bin-tool/default.nix  | 84 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 pkgs/top-level/python-packages.nix            |  2 -
 4 files changed, 86 insertions(+), 85 deletions(-)
 delete mode 100644 pkgs/development/python-modules/cve-bin-tool/default.nix
 create mode 100644 pkgs/tools/security/cve-bin-tool/default.nix

diff --git a/pkgs/development/python-modules/cve-bin-tool/default.nix b/pkgs/development/python-modules/cve-bin-tool/default.nix
deleted file mode 100644
index 61ae8976815e..000000000000
--- a/pkgs/development/python-modules/cve-bin-tool/default.nix
+++ /dev/null
@@ -1,83 +0,0 @@
-{ lib
-, buildPythonPackage
-, fetchFromGitHub
-, jsonschema
-, plotly
-, pytest
-, pytest-xdist
-, pytest-cov
-, pytest-asyncio
-, beautifulsoup4
-, pyyaml
-, isort
-, py
-, jinja2
-, rpmfile
-, reportlab
-, zstandard
-, rich
-, aiohttp
-, toml
-  # aiohttp[speedups]
-, aiodns
-, brotlipy
-, cchardet
-, pillow
-, pytestCheckHook
-}:
-buildPythonPackage {
-  pname = "cve-bin-tool";
-  version = "unstable-2021-04-15";
-
-  src = fetchFromGitHub {
-    owner = "intel";
-    repo = "cve-bin-tool";
-    rev = "10cb6fd0baffe35babfde024bc8c70aa58629237";
-    sha256 = "STf0tJBpadBqsbC+MghBai8zahDkrXfLoFRJ+84wvvY=";
-  };
-
-  # Wants to open a sqlite database, access the internet, etc
-  doCheck = false;
-
-  propagatedBuildInputs = [
-    jsonschema
-    plotly
-    pytest
-    pytest-xdist
-    pytest-cov
-    pytest-asyncio
-    beautifulsoup4
-    pyyaml
-    isort
-    py
-    jinja2
-    rpmfile
-    reportlab
-    zstandard
-    rich
-    aiohttp
-    toml
-
-    # aiohttp[speedups]
-    aiodns
-    brotlipy
-    cchardet
-    # needed by brotlipy
-    pillow
-  ];
-
-  checkInputs = [
-    pytestCheckHook
-  ];
-
-  pythonImportsCheck = [
-    "cve_bin_tool"
-  ];
-
-  meta = with lib; {
-    description = "CVE Binary Checker Tool";
-    homepage = "https://github.com/intel/cve-bin-tool";
-    license = licenses.gpl3Only;
-    maintainers = teams.determinatesystems.members;
-  };
-}
diff --git a/pkgs/tools/security/cve-bin-tool/default.nix b/pkgs/tools/security/cve-bin-tool/default.nix
new file mode 100644
index 000000000000..fac922628752
--- /dev/null
+++ b/pkgs/tools/security/cve-bin-tool/default.nix
@@ -0,0 +1,84 @@
+{ lib
+, buildPythonApplication
+, fetchFromGitHub
+, jsonschema
+, plotly
+, pytest
+, pytest-xdist
+, pytest-cov
+, pytest-asyncio
+, beautifulsoup4
+, pyyaml
+, isort
+, py
+, jinja2
+, rpmfile
+, reportlab
+, zstandard
+, rich
+, aiohttp
+, toml
+, distro
+  # aiohttp[speedups]
+, aiodns
+, brotlipy
+, cchardet
+, pillow
+, pytestCheckHook
+}:
+buildPythonApplication rec {
+  pname = "cve-bin-tool";
+  version = "2.2.1";
+
+  src = fetchFromGitHub {
+    owner = "intel";
+    repo = "cve-bin-tool";
+    rev = "v${version}";
+    sha256 = "087w7fsc4vd4sjz8ww6q71b108yhz94ydr76d99rhlmcqsq7fihs";
+  };
+
+  # Wants to open a sqlite database, access the internet, etc
+  doCheck = false;
+
+  propagatedBuildInputs = [
+    jsonschema
+    plotly
+    pytest
+    pytest-xdist
+    pytest-cov
+    pytest-asyncio
+    beautifulsoup4
+    pyyaml
+    isort
+    py
+    jinja2
+    rpmfile
+    reportlab
+    zstandard
+    rich
+    aiohttp
+    toml
+    distro
+    # aiohttp[speedups]
+    aiodns
+    brotlipy
+    cchardet
+    # needed by brotlipy
+    pillow
+  ];
+
+  checkInputs = [
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [
+    "cve_bin_tool"
+  ];
+
+  meta = with lib; {
+    description = "CVE Binary Checker Tool";
+    homepage = "https://github.com/intel/cve-bin-tool";
+    license = licenses.gpl3Only;
+    maintainers = teams.determinatesystems.members;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b2374b9c13c4..d8d543068fda 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4168,6 +4168,8 @@ with pkgs;
 
   cwebbin = callPackage ../development/tools/misc/cwebbin { };
 
+  cve-bin-tool = python3Packages.callPackage ../tools/security/cve-bin-tool { };
+
   cvs-fast-export = callPackage ../applications/version-management/cvs-fast-export { };
 
   dadadodo = callPackage ../tools/text/dadadodo { };
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 934e2d87f780..c22a4c18860d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1770,8 +1770,6 @@ in {
 
   curve25519-donna = callPackage ../development/python-modules/curve25519-donna { };
 
-  cve-bin-tool = callPackage ../development/python-modules/cve-bin-tool { };
-
   cvxopt = callPackage ../development/python-modules/cvxopt { };
 
   cvxpy = callPackage ../development/python-modules/cvxpy { };
