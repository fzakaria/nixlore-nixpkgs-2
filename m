From: "chessai" <chessai1996@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] init pywit
Date: Wed, 26 May 2021 21:41:39 +0000
Message-ID: <124548.patch.d11c50e4cdaf@nixpkgs.nixlore.dev>
In-Reply-To: <124548@nixpkgs.nixlore.dev>
References: <124548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124548/commits/d11c50e4cdaf969a8bc6bc6664cce23e8627564c
X-GitHub-Login: chessai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/wit/default.nix | 15 +++++++++++++++
 pkgs/top-level/python-packages.nix              |  2 ++
 2 files changed, 17 insertions(+)
 create mode 100644 pkgs/development/python-modules/wit/default.nix

diff --git a/pkgs/development/python-modules/wit/default.nix b/pkgs/development/python-modules/wit/default.nix
new file mode 100644
index 000000000000..1355910ec400
--- /dev/null
+++ b/pkgs/development/python-modules/wit/default.nix
@@ -0,0 +1,15 @@
+{ lib, buildPythonPackage, fetchPypi
+, requests, prompt_toolkit
+}:
+
+buildPythonPackage rec {
+  pname = "wit";
+  version = "6.0.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0y1m33anfsfd1aq4w2zz8s7c8ifhhxnvyxl75apaq37f8z0qlfqm";
+  };
+
+  propagatedBuildInputs =  [ requests prompt_toolkit ];
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index adb4a4aa4038..d831fc673e6e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8560,6 +8560,8 @@ in {
 
   winsspi = callPackage ../development/python-modules/winsspi { };
 
+  wit = callPackage ../development/python-modules/wit { };
+
   wled = callPackage ../development/python-modules/wled { };
 
   woob = callPackage ../development/python-modules/woob { };
