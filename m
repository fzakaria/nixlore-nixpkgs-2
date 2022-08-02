From: "Emily Trau" <me@angus.ws>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] blindelephant: init at 7
Date: Tue, 02 Aug 2022 12:05:58 +0000
Message-ID: <184807.patch.a9f1e5e6c29a@nixpkgs.nixlore.dev>
In-Reply-To: <184807@nixpkgs.nixlore.dev>
References: <184807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184807/commits/a9f1e5e6c29a778c0b4183b08d94ce8ac2597c1d
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/blindelephant/default.nix | 23 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/tools/security/blindelephant/default.nix

diff --git a/pkgs/tools/security/blindelephant/default.nix b/pkgs/tools/security/blindelephant/default.nix
new file mode 100644
index 000000000000..5869be4ffb19
--- /dev/null
+++ b/pkgs/tools/security/blindelephant/default.nix
@@ -0,0 +1,23 @@
+{ lib, python2, fetchsvn }:
+
+python2.pkgs.buildPythonApplication rec {
+  pname = "blindelephant";
+  version = "7";
+
+  src = fetchsvn {
+    url = "svn://svn.code.sf.net/p/blindelephant/code/trunk/src";
+    rev = version;
+    sha256 = "0caqlmml23zz3bf0d0q795b2gml62zz78fd4cci8fsh2ydsgz2lg";
+  };
+
+  # Project doesn't contain tests
+  doCheck = false;
+  pythonImportsCheck = [ "blindelephant" ];
+
+  meta = with lib; {
+    description = "A generic web application fingerprinter that produces results by examining a small set of static files";
+    homepage = "http://blindelephant.sourceforge.net/";
+    license = licenses.lgpl3Only;
+    maintainers = with maintainers; [ emilytrau ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ab743a3ff934..d2b4ffa97c45 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4759,6 +4759,8 @@ with pkgs;
 
   blahtexml = callPackage ../tools/typesetting/tex/blahtexml { };
 
+  blindelephant = callPackage ../tools/security/blindelephant { };
+
   blueberry = callPackage ../tools/bluetooth/blueberry { };
 
   blueman = callPackage ../tools/bluetooth/blueman { };
