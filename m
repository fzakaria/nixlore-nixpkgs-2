From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] python310Packages.megaplan: init at 1.4
Date: Tue, 16 Aug 2022 08:45:46 +0000
Message-ID: <186915.patch.0df5d0636545@nixpkgs.nixlore.dev>
In-Reply-To: <186915@nixpkgs.nixlore.dev>
References: <186915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186915/commits/0df5d0636545e3140731ba280734932f1ed31a3b
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/megaplan/default.nix       | 20 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 22 insertions(+)
 create mode 100644 pkgs/development/python-modules/megaplan/default.nix

diff --git a/pkgs/development/python-modules/megaplan/default.nix b/pkgs/development/python-modules/megaplan/default.nix
new file mode 100644
index 000000000000..d645a456db4f
--- /dev/null
+++ b/pkgs/development/python-modules/megaplan/default.nix
@@ -0,0 +1,20 @@
+{ lib, fetchPypi, buildPythonPackage }:
+
+buildPythonPackage rec {
+  pname = "megaplan";
+  version = "1.4";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-Cq1oqZwxtfEuVsSjMLLaoADRbAeCiiPz9uhy1f3XE6Q=";
+  };
+
+  pythonImprotsCheck = [ "megaplan" ];
+
+  meta = with lib; {
+    description = "Python interface to megaplan.ru API";
+    homepage = "https://pypi.org/project/megaplan";
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ onny ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9e7c6ef23b2f..59c7dafa9823 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5473,6 +5473,8 @@ in {
 
   mediapy = callPackage ../development/python-modules/mediapy { };
 
+  megaplan = callPackage ../development/python-modules/megaplan { };
+
   meilisearch = callPackage ../development/python-modules/meilisearch { };
 
   meinheld = callPackage ../development/python-modules/meinheld { };
