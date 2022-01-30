From: "Kira Bruneau" <kira.bruneau@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pygls: relax version requirement for pydantic
Date: Sun, 30 Jan 2022 00:45:05 +0000
Message-ID: <157332.patch.d6e2c96c0370@nixpkgs.nixlore.dev>
In-Reply-To: <157332@nixpkgs.nixlore.dev>
References: <157332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157332/commits/d6e2c96c0370525efeb81c622b10a9206b8b2175
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pygls/default.nix   |  4 ++++
 .../python-modules/pygls/relax-requirements.patch   | 13 +++++++++++++
 2 files changed, 17 insertions(+)
 create mode 100644 pkgs/development/python-modules/pygls/relax-requirements.patch

diff --git a/pkgs/development/python-modules/pygls/default.nix b/pkgs/development/python-modules/pygls/default.nix
index 4c557b2676cd..bbe56d6b4302 100644
--- a/pkgs/development/python-modules/pygls/default.nix
+++ b/pkgs/development/python-modules/pygls/default.nix
@@ -22,6 +22,10 @@ buildPythonPackage rec {
     sha256 = "sha256-/nmDaA67XzrrmfwlBm5syTS4hn25m30Zb3gvOdL+bR8=";
   };
 
+  patches = [
+    ./relax-requirements.patch
+  ];
+
   SETUPTOOLS_SCM_PRETEND_VERSION = version;
   nativeBuildInputs = [ setuptools-scm ];
 
diff --git a/pkgs/development/python-modules/pygls/relax-requirements.patch b/pkgs/development/python-modules/pygls/relax-requirements.patch
new file mode 100644
index 000000000000..c185d00ad681
--- /dev/null
+++ b/pkgs/development/python-modules/pygls/relax-requirements.patch
@@ -0,0 +1,13 @@
+diff --git a/setup.cfg b/setup.cfg
+index 8b86fb8..2606228 100644
+--- a/setup.cfg
++++ b/setup.cfg
+@@ -25,7 +25,7 @@ classifiers =
+ setup_requires = setuptools>=44; wheel; setuptools_scm>=3.4.3; toml
+ packages = find:
+ zip_safe = False
+-install_requires = pydantic>=1.7,<1.9; typeguard>=2.10.0,<3
++install_requires = pydantic>=1.7,<2; typeguard>=2.10.0,<3
+ include_package_data = True
+ tests_require =
+     mock==3.0.5
