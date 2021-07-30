From: "Ben Wolsieffer" <benwolsieffer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.zipstream-new: init at 1.1.8
Date: Fri, 30 Jul 2021 20:13:43 +0000
Message-ID: <132164.patch.11c9e2b985d6@nixpkgs.nixlore.dev>
In-Reply-To: <132164@nixpkgs.nixlore.dev>
References: <132164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132164/commits/11c9e2b985d6db942ce22f4b865c26bb26420314
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a dependency of octoprint.
---
 .../python-modules/zipstream-new/default.nix  | 23 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/development/python-modules/zipstream-new/default.nix

diff --git a/pkgs/development/python-modules/zipstream-new/default.nix b/pkgs/development/python-modules/zipstream-new/default.nix
new file mode 100644
index 000000000000..2083a4a319dd
--- /dev/null
+++ b/pkgs/development/python-modules/zipstream-new/default.nix
@@ -0,0 +1,23 @@
+{ lib, buildPythonPackage, fetchPypi }:
+
+buildPythonPackage rec {
+  pname = "zipstream-new";
+  version = "1.1.8";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0xhw24zhibmyypcdbmvql02jcf3npisb29lx71w1drcl3ccgwcdh";
+  };
+
+  # No tests in PyPI archive
+  doCheck = false;
+
+  pythonImportsCheck = [ "zipstream" ];
+
+  meta = with lib; {
+    description = "A zip archive generator";
+    homepage = "https://github.com/arjan-s/python-zipstream";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ lopsided98 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ced481b704ce..ed65b2bd1696 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9550,6 +9550,8 @@ in {
 
   zipstream = callPackage ../development/python-modules/zipstream { };
 
+  zipstream-new = callPackage ../development/python-modules/zipstream-new { };
+
   zm-py = callPackage ../development/python-modules/zm-py { };
 
   zodb = callPackage ../development/python-modules/zodb { };
