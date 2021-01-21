From: "Elliot Cameron" <nixpkgs-commits@deshaw.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python312Packages.remctl: init at 3.18
Date: Thu, 21 Jan 2021 13:35:42 +0000
Message-ID: <110336.patch.f334e1e3bdc7@nixpkgs.nixlore.dev>
In-Reply-To: <110336@nixpkgs.nixlore.dev>
References: <110336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110336/commits/f334e1e3bdc71e4663f5c394c520e8b88f812979
X-GitHub-Login: invokesus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/remctl/default.nix         | 21 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 ++++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/development/python-modules/remctl/default.nix

diff --git a/pkgs/development/python-modules/remctl/default.nix b/pkgs/development/python-modules/remctl/default.nix
new file mode 100644
index 000000000000..3e672e9e56d2
--- /dev/null
+++ b/pkgs/development/python-modules/remctl/default.nix
@@ -0,0 +1,21 @@
+{
+  lib,
+  buildPythonPackage,
+  pythonOlder,
+  remctl-c, # remctl from pkgs, not from pythonPackages
+  typing,
+}:
+
+buildPythonPackage {
+  inherit (remctl-c)
+    meta
+    pname
+    src
+    version
+    ;
+  setSourceRoot = "sourceRoot=$(echo */python)";
+
+  buildInputs = [ remctl-c ];
+
+  propagatedBuildInputs = lib.optionals (pythonOlder "3.5") [ typing ];
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f9459619033f..0fc8bf0a2c6f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13542,6 +13542,10 @@ self: super: with self; {
 
   remarshal = callPackage ../development/python-modules/remarshal { };
 
+  remctl = callPackage ../development/python-modules/remctl {
+    remctl-c = pkgs.remctl;
+  };
+
   remi = callPackage ../development/python-modules/remi { };
 
   remote-pdb = callPackage ../development/python-modules/remote-pdb { };
