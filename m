From: "Vikram Narayanan" <vikram186@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flake8-polyfill: fix build
Date: Thu, 25 Nov 2021 05:47:40 +0000
Message-ID: <147332.patch.3fee224dcc9c@nixpkgs.nixlore.dev>
In-Reply-To: <147332@nixpkgs.nixlore.dev>
References: <147332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147332/commits/3fee224dcc9c754fe1bc15fb60889fc3b0670f61
X-GitHub-Login: arkivm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/flake8-polyfill/default.nix       | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/flake8-polyfill/default.nix b/pkgs/development/python-modules/flake8-polyfill/default.nix
index 050a6d4f9c8a..75b8f852e0d7 100644
--- a/pkgs/development/python-modules/flake8-polyfill/default.nix
+++ b/pkgs/development/python-modules/flake8-polyfill/default.nix
@@ -1,5 +1,5 @@
 { lib, fetchPypi, buildPythonPackage
-, flake8
+, flake8, fetchpatch
 , mock, pep8, pytest }:
 
 buildPythonPackage rec {
@@ -11,6 +11,16 @@ buildPythonPackage rec {
     sha256 = "1nlf1mkqw856vi6782qcglqhaacb23khk9wkcgn55npnjxshhjz4";
   };
 
+  patches = [
+    # allow newer flake8 versions
+    # update when there is a version upgrade to flake8.
+    (fetchpatch {
+      url = "https://github.com/PyCQA/flake8-polyfill/pull/14/commits/649ee70574e5f64c09ada38da38dab6761c34549.patch";
+      sha256 = "sha256-WhASXEyVFQwDWq/sOclE9SQzrT5TDLk/s5yg326slKM=";
+      name = "fix-version.patch";
+    })
+  ];
+
   postPatch = ''
     # Failed: [pytest] section in setup.cfg files is no longer supported, change to [tool:pytest] instead.
     substituteInPlace setup.cfg \
