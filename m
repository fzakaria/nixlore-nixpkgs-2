From: "Scott Worley" <scottworley@scottworley.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.yamale: Init at 2.2.0
Date: Fri, 19 Jun 2020 21:23:42 +0000
Message-ID: <91125.patch.41586d090b89@nixpkgs.nixlore.dev>
In-Reply-To: <91125@nixpkgs.nixlore.dev>
References: <91125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91125/commits/41586d090b899632faafe5f77f6c84c3b4d20016
X-GitHub-Login: chkno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/yamale/default.nix         | 24 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/development/python-modules/yamale/default.nix

diff --git a/pkgs/development/python-modules/yamale/default.nix b/pkgs/development/python-modules/yamale/default.nix
new file mode 100644
index 000000000000..65ff3bf9c4fd
--- /dev/null
+++ b/pkgs/development/python-modules/yamale/default.nix
@@ -0,0 +1,24 @@
+{ lib, buildPythonPackage, fetchFromGitHub, pytest, pyyaml, }:
+
+buildPythonPackage rec {
+  version = "2.2.0";
+  pname = "yamale";
+
+  src = fetchFromGitHub {
+    owner = "23andMe";
+    repo = "Yamale";
+    rev = "${version}";
+    sha256 = "1xhxy3xk4bhy0fcnqif5cj0rf2sd1ifa1z077gp01r4j9vb65s0q";
+  };
+
+  propagatedBuildInputs = [ pyyaml ];
+
+  checkInputs = [ pytest ];
+
+  meta = with lib; {
+    description = "A schema and validator for YAML.";
+    homepage = "https://github.com/23andMe/Yamale";
+    license = licenses.mit;
+    maintainers = with maintainers; [ chkno ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1b772561929c..092c3556438f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6098,6 +6098,8 @@ in {
 
   xxhash = callPackage ../development/python-modules/xxhash { };
 
+  yamale = callPackage ../development/python-modules/yamale { };
+
   ydiff = callPackage ../development/python-modules/ydiff { };
 
   yoda = toPythonModule (pkgs.yoda.override {
