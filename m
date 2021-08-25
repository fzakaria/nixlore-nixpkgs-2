From: "Michael Colicchia" <michael.colicchia@imio.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Python3Packages.versiontag: init at 1.2.0
Date: Wed, 25 Aug 2021 12:32:27 +0000
Message-ID: <135668.patch.d60f63ec966a@nixpkgs.nixlore.dev>
In-Reply-To: <135668@nixpkgs.nixlore.dev>
References: <135668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135668/commits/d60f63ec966a52108a8a22a9aa53d0c0f31eac5a
X-GitHub-Login: MaskedBelgian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fix(typo)

fix(typo)

fix(typo)
---
 .../python-modules/versiontag/default.nix     | 24 +++++++++++++++++++
 pkgs/development/python-modules/{}            |  0
 pkgs/top-level/python-packages.nix            |  2 ++
 3 files changed, 26 insertions(+)
 create mode 100644 pkgs/development/python-modules/versiontag/default.nix
 create mode 100644 pkgs/development/python-modules/{}

diff --git a/pkgs/development/python-modules/versiontag/default.nix b/pkgs/development/python-modules/versiontag/default.nix
new file mode 100644
index 000000000000..aebf40a40f51
--- /dev/null
+++ b/pkgs/development/python-modules/versiontag/default.nix
@@ -0,0 +1,24 @@
+{ lib, buildPythonPackage, fetchFromGitHub, git }:
+
+buildPythonPackage rec {
+  pname = "versiontag";
+  version = "1.2.0";
+
+  src = fetchFromGitHub {
+    owner = "thelabnyc";
+    repo = "python-versiontag";
+    rev = "r${version}";
+    sha256 = "1axv2214ykgv5adajv10v2zy5fr9v77db54rkik6ja29p66zl90n";
+  };
+
+  checkInputs = [ git ];
+
+  pythonImportsCheck = [ "versiontag" ];
+
+  meta = with lib; {
+    description = "Python library designed to make accessing the current version number of your software easy";
+    homepage = "https://github.com/thelabnyc/python-versiontag";
+    license = licenses.isc;
+    maintainers = with maintainers; [ MaskedBelgian ];
+  };
+}
diff --git a/pkgs/development/python-modules/{} b/pkgs/development/python-modules/{}
new file mode 100644
index 000000000000..e69de29bb2d1
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e5405bf7e32f..14b2fa3fb897 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9204,6 +9204,8 @@ in {
 
   versioneer = callPackage ../development/python-modules/versioneer { };
 
+  versiontag = callPackage ../development/python-modules/versiontag { };
+
   versiontools = callPackage ../development/python-modules/versiontools { };
 
   vertica-python = callPackage ../development/python-modules/vertica-python { };
