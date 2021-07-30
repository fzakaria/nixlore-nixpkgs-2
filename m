From: "Ben Wolsieffer" <benwolsieffer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.immutabledict: init at 2.1.0
Date: Fri, 30 Jul 2021 20:13:44 +0000
Message-ID: <132164.patch.4a82d49f91b5@nixpkgs.nixlore.dev>
In-Reply-To: <132164@nixpkgs.nixlore.dev>
References: <132164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132164/commits/4a82d49f91b5efe837b3576c4fe0dbd3b0174d75
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a dependency of octoprint.
---
 .../python-modules/immutabledict/default.nix  | 23 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/development/python-modules/immutabledict/default.nix

diff --git a/pkgs/development/python-modules/immutabledict/default.nix b/pkgs/development/python-modules/immutabledict/default.nix
new file mode 100644
index 000000000000..376914e5a607
--- /dev/null
+++ b/pkgs/development/python-modules/immutabledict/default.nix
@@ -0,0 +1,23 @@
+{ lib, buildPythonPackage, fetchPypi }:
+
+buildPythonPackage rec {
+  pname = "immutabledict";
+  version = "2.1.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0ylnddj3x1zvak4fp69bk2c56k3zbfgrf2q5jk9kvlj61zrvhgv7";
+  };
+
+  # No tests in PyPI archive
+  doCheck = false;
+
+  pythonImportsCheck = [ "immutabledict" ];
+
+  meta = with lib; {
+    description = "A fork of frozendict, an immutable wrapper around dictionaries.";
+    homepage = "https://github.com/corenting/immutabledict";
+    license = licenses.mit;
+    maintainers = with maintainers; [ lopsided98 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ed65b2bd1696..b496dcd1bc61 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3513,6 +3513,8 @@ in {
 
   immutables = callPackage ../development/python-modules/immutables { };
 
+  immutabledict = callPackage ../development/python-modules/immutabledict { };
+
   impacket = callPackage ../development/python-modules/impacket { };
 
   importlib-metadata = callPackage ../development/python-modules/importlib-metadata { };
