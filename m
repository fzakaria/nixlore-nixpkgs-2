From: "Parthiv Seetharaman" <pachum99@myrdd.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.seafobj: init at unstable-2021-07-08
Date: Sat, 25 Dec 2021 08:12:50 +0000
Message-ID: <152069.patch.70359744ca07@nixpkgs.nixlore.dev>
In-Reply-To: <152069@nixpkgs.nixlore.dev>
References: <152069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152069/commits/70359744ca07ddc8561af7ecce90c62ec19aa2b2
X-GitHub-Login: Pacman99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/seafobj/default.nix        | 30 +++++++++++++++++++
 .../python-modules/seafobj/setuptools.patch   | 24 +++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 3 files changed, 56 insertions(+)
 create mode 100644 pkgs/development/python-modules/seafobj/default.nix
 create mode 100644 pkgs/development/python-modules/seafobj/setuptools.patch

diff --git a/pkgs/development/python-modules/seafobj/default.nix b/pkgs/development/python-modules/seafobj/default.nix
new file mode 100644
index 000000000000..e900ef7883de
--- /dev/null
+++ b/pkgs/development/python-modules/seafobj/default.nix
@@ -0,0 +1,30 @@
+{ lib
+, fetchFromGitHub
+, buildPythonPackage
+}:
+
+buildPythonPackage rec {
+  pname = "seafobj";
+  version = "unstable-2021-07-08";
+
+  src = fetchFromGitHub {
+    owner = "haiwen";
+    repo = "seafobj";
+    rev = "df13a98e7e32c926083ca60bb7fb1bbc4dfcdbd0";
+    sha256 = "0jwgbx083mwwh18x7450igq748bbld9s7zgibwv1cxwrrny1aari";
+  };
+
+  patches = [
+    ./setuptools.patch
+  ];
+
+  doCheck = false; # disabled because it requires a ccnet environment
+
+  meta = with lib; {
+    homepage = "https://github.com/haiwen/seafobj";
+    description = "Python library for accessing seafile data model";
+    license = licenses.asl20;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ pacman99 ];
+  };
+}
diff --git a/pkgs/development/python-modules/seafobj/setuptools.patch b/pkgs/development/python-modules/seafobj/setuptools.patch
new file mode 100644
index 000000000000..2a4e8c9ff583
--- /dev/null
+++ b/pkgs/development/python-modules/seafobj/setuptools.patch
@@ -0,0 +1,24 @@
+diff --git a/setup.py b/setup.py
+new file mode 100644
+index 0000000..898cbe7
+--- /dev/null
++++ b/setup.py
+@@ -0,0 +1,18 @@
++from setuptools import setup, find_packages
++
++__version__ = '7.0.0'
++
++
++setup(name='seafobj',
++      version=__version__,
++      license='ASL2',
++      description='python library for accessing seafile data model',
++      author='Shuai Lin',
++      author_email='linshuai2012@gmail.com',
++      url='http://seafile.com',
++      platforms=['Any'],
++      packages=find_packages(exclude=["test.*", "test"]),
++      classifiers=['Development Status :: 4 - Beta',
++                   'License :: OSI Approved :: Apache Software License',
++                   'Operating System :: OS Independent',
++                   'Programming Language :: Python'])
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index cf500972540d..05be3ea51656 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8863,6 +8863,8 @@ in {
 
   seabreeze = callPackage ../development/python-modules/seabreeze { };
 
+  seafobj = callPackage ../development/python-modules/seafobj { };
+
   seaserv = toPythonModule (pkgs.seafile-server.override {
     python3 = self.python;
   });
