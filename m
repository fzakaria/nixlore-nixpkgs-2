From: "Armijn Hemel" <armijn@tjaldur.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vivisect: enable building for Python 3
Date: Fri, 17 Sep 2021 17:49:06 +0000
Message-ID: <138308.patch.10f19394e2a6@nixpkgs.nixlore.dev>
In-Reply-To: <138308@nixpkgs.nixlore.dev>
References: <138308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138308/commits/10f19394e2a6bdf4040327bbfe4f08323e5f7719
X-GitHub-Login: armijnhemel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/vivisect/default.nix |  5 ++++-
 .../vivisect/vivisect-cxxfilt-version.patch         | 13 +++++++++++++
 2 files changed, 17 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/python-modules/vivisect/vivisect-cxxfilt-version.patch

diff --git a/pkgs/development/python-modules/vivisect/default.nix b/pkgs/development/python-modules/vivisect/default.nix
index 5dc8bc2254d4..207b780e38c9 100644
--- a/pkgs/development/python-modules/vivisect/default.nix
+++ b/pkgs/development/python-modules/vivisect/default.nix
@@ -11,7 +11,6 @@
 buildPythonPackage rec {
   pname = "vivisect";
   version = "1.0.4";
-  disabled = isPy3k;
 
   src = fetchPypi {
     inherit pname version;
@@ -26,6 +25,10 @@ buildPythonPackage rec {
     pycparser
   ];
 
+  patches = [
+    ./vivisect-cxxfilt-version.patch
+  ];
+
   preBuild = ''
     sed "s@==.*'@'@" -i setup.py
   '';
diff --git a/pkgs/development/python-modules/vivisect/vivisect-cxxfilt-version.patch b/pkgs/development/python-modules/vivisect/vivisect-cxxfilt-version.patch
new file mode 100644
index 000000000000..92a021d03c94
--- /dev/null
+++ b/pkgs/development/python-modules/vivisect/vivisect-cxxfilt-version.patch
@@ -0,0 +1,13 @@
+diff --git a/setup.py b/setup.py
+index 549d00b..c81d0bc 100644
+--- a/setup.py
++++ b/setup.py
+@@ -31,7 +31,7 @@ setup(
+     install_requires=[
+         'pyasn1>=0.4.5,<0.5.0',
+         'pyasn1-modules>=0.2.4,<0.3.0',
+-        'cxxfilt>=0.2.1,<0.3.0',
++        'cxxfilt>=0.2.1,<=0.3.0',
+         'msgpack>=1.0.0,<1.1.0',
+         'pycparser>=2.20',
+     ],
