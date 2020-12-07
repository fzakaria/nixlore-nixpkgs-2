From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python37Packages.flufl_i18n: Disable tests
Date: Mon, 07 Dec 2020 00:36:12 +0000
Message-ID: <106121.patch.d30fe3708be7@nixpkgs.nixlore.dev>
In-Reply-To: <106121@nixpkgs.nixlore.dev>
References: <106121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106121/commits/d30fe3708be7718e8669345e0fd87fee64bf68a8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/flufl/i18n.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/flufl/i18n.nix b/pkgs/development/python-modules/flufl/i18n.nix
index 3bd2966fad59..b980449661ee 100644
--- a/pkgs/development/python-modules/flufl/i18n.nix
+++ b/pkgs/development/python-modules/flufl/i18n.nix
@@ -6,6 +6,10 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [ atpublic ];
 
+  doCheck = false;
+
+  pythonImportsCheck = [ "flufl.i18n" ];
+
   src = fetchPypi {
     inherit pname version;
     sha256 = "dcca738be27f2c43ddf6f9307667a17478353190071f38a9f92c9af8d2252ba4";
