From: "Jordan Isaacs" <mail@jdisaacs.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pecli: init at v0.1.4
Date: Mon, 24 Apr 2023 19:49:57 +0000
Message-ID: <228005.patch.9febc4b94931@nixpkgs.nixlore.dev>
In-Reply-To: <228005@nixpkgs.nixlore.dev>
References: <228005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228005/commits/9febc4b94931da463cb2680a56e216c2c19605cd
X-GitHub-Login: jordanisaacs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/pecli/default.nix | 19 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 21 insertions(+)
 create mode 100644 pkgs/development/tools/misc/pecli/default.nix

diff --git a/pkgs/development/tools/misc/pecli/default.nix b/pkgs/development/tools/misc/pecli/default.nix
new file mode 100644
index 000000000000..f41a47369472
--- /dev/null
+++ b/pkgs/development/tools/misc/pecli/default.nix
@@ -0,0 +1,19 @@
+{ lib, python3 }:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "pecli";
+  version = "0.1.4";
+
+  src = python3.pkgs.fetchPypi {
+    inherit pname version;
+    hash = "sha256-+BVMBqAFfveJy9I9KeoNJpWv8U3OJOzuyyy+cIl5WoA=";
+  };
+
+  propagatedBuildInputs = with python3.pkgs; [ pefile yara-python python-magic virustotal-api ipython ];
+
+  meta = with lib; {
+    homepage = "https://github.com/Te-k/pecli";
+    maintainers = with lib.maintainers; [ jordanisaacs ];
+    license = lib.licenses.mit;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8c5cae91ff1c..ccda81cff895 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -39137,4 +39137,6 @@ with pkgs;
   resgate = callPackage ../servers/resgate { };
 
   oversteer = callPackage ../applications/misc/oversteer { };
+
+  pecli = callPackage ../development/tools/misc/pecli { };
 }
