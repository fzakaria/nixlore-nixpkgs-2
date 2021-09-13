From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python39Packages.black: allow setuptools_scm-6.3.0
Date: Mon, 13 Sep 2021 07:04:00 +0000
Message-ID: <137617.patch.590c962ae1d8@nixpkgs.nixlore.dev>
In-Reply-To: <137617@nixpkgs.nixlore.dev>
References: <137617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137617/commits/590c962ae1d87a356f151760a9360170ff5ad272
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change fixes build failure on staging as it uses newer
setuptools_scm-6.3.0:
  ERROR: Could not find a version that satisfies the
    requirement setuptools_scm~=6.0.1 (from versions: none)
  ERROR: No matching distribution found for setuptools_scm~=6.0.1
---
 pkgs/development/python-modules/black/default.nix    |  3 +++
 .../python-modules/black/newer-setuptools_scm.patch  | 12 ++++++++++++
 2 files changed, 15 insertions(+)
 create mode 100644 pkgs/development/python-modules/black/newer-setuptools_scm.patch

diff --git a/pkgs/development/python-modules/black/default.nix b/pkgs/development/python-modules/black/default.nix
index 772ad57e7fe3..ae9b36772d2c 100644
--- a/pkgs/development/python-modules/black/default.nix
+++ b/pkgs/development/python-modules/black/default.nix
@@ -29,6 +29,9 @@ buildPythonPackage rec {
     sha256 = "sha256-VwYI0oqjrxeSuYxKM326xjZ4d7R7EriKtCCVz8GmJ8I=";
   };
 
+  # upstream backport to allow setuptools_scm-6.3
+  patches = [ ./newer-setuptools_scm.patch ];
+
   nativeBuildInputs = [ setuptools-scm ];
 
   # Necessary for the tests to pass on Darwin with sandbox enabled.
diff --git a/pkgs/development/python-modules/black/newer-setuptools_scm.patch b/pkgs/development/python-modules/black/newer-setuptools_scm.patch
new file mode 100644
index 000000000000..8abcd2f85ef9
--- /dev/null
+++ b/pkgs/development/python-modules/black/newer-setuptools_scm.patch
@@ -0,0 +1,12 @@
+Upstream patch with whitespace change:
+https://github.com/psf/black/commit/41e670064063e3e221b1c3c40db5aaae784b5231.patch
+--- a/pyproject.toml
++++ b/pyproject.toml
+@@ -23,1 +23,1 @@ extend-exclude = '''
+-requires = ["setuptools>=41.0", "setuptools_scm~=6.0.1", "wheel"]
++requires = ["setuptools>=45.0", "setuptools_scm[toml]>=6.3.1", "wheel"]
+--- a/setup.cfg
++++ b/setup.cfg
+@@ -1,1 +1,1 @@
+-	setuptools_scm~=6.0.1
++	setuptools_scm[toml]>=6.3.1
