From: "tilcreator" <tilcreator@tc-j.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.fdt: init at 0.3.2
Date: Wed, 26 Jan 2022 17:48:28 +0000
Message-ID: <156885.patch.900949c48fd0@nixpkgs.nixlore.dev>
In-Reply-To: <156885@nixpkgs.nixlore.dev>
References: <156885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156885/commits/900949c48fd0b16fc0d28bfc55557016cc2125de
X-GitHub-Login: TilCreator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/fdt/default.nix            | 24 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/development/python-modules/fdt/default.nix

diff --git a/pkgs/development/python-modules/fdt/default.nix b/pkgs/development/python-modules/fdt/default.nix
new file mode 100644
index 000000000000..97f50fd7cad1
--- /dev/null
+++ b/pkgs/development/python-modules/fdt/default.nix
@@ -0,0 +1,24 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, pythonOlder
+}:
+
+buildPythonPackage rec {
+  pname = "fdt";
+  version = "0.3.2";
+
+  disabled = pythonOlder "3.5";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "c16ad9558497412b57118724f945f4043dbd5014ce55c238963b0ff47ea0de34";
+  };
+
+  meta = with lib; {
+    description = "Flattened Device Tree Python Module";
+    homepage = "https://github.com/molejar/pyFDT";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ tilcreator ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9cd3243d1a98..381d687d20d7 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2780,6 +2780,8 @@ in {
 
   fb-re2 = callPackage ../development/python-modules/fb-re2 { };
 
+  fdt = callPackage ../development/python-modules/fdt { };
+
   fe25519 = callPackage ../development/python-modules/fe25519 { };
 
   feedgen = callPackage ../development/python-modules/feedgen { };
