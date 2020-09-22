From: "Mat Marini" <mat@marini.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] t_py: init at 2020-04-11
Date: Tue, 22 Sep 2020 15:09:16 +0000
Message-ID: <98474.patch.78a9105d7532@nixpkgs.nixlore.dev>
In-Reply-To: <98474@nixpkgs.nixlore.dev>
References: <98474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98474/commits/78a9105d75322888899cdb75de9d128359b9837e
X-GitHub-Login: illiusdope
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/t_py/default.nix | 26 +++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix         |  2 ++
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/applications/misc/t_py/default.nix

diff --git a/pkgs/applications/misc/t_py/default.nix b/pkgs/applications/misc/t_py/default.nix
new file mode 100644
index 000000000000..ca3fa263fe9b
--- /dev/null
+++ b/pkgs/applications/misc/t_py/default.nix
@@ -0,0 +1,26 @@
+{ lib, buildPythonApplication, fetchFromGitHub, cram }:
+
+buildPythonApplication {
+  pname = "t";
+  version = "unstable-2020-04-11";
+
+  src = fetchFromGitHub {
+    owner = "sjl";
+    repo = "t";
+    rev = "815ccaf4f0bf2acb2a7f2cb330bf0532d782f408";
+    sha256 = "1bi2hpdgwbqhcy88laba7h6kiqxvz75qqaf6sq221n39zfdl8n1g";
+  };
+
+  checkInputs = [ cram ];
+
+  checkPhase = ''
+    cram -v tests/*
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/sjl/t";
+    description = "Simple command-line todo list manager";
+    license = licenses.mit;
+    maintainers = [ maintainers.illiusdope ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f69cc670dc48..14d63f1dcff7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7307,6 +7307,8 @@ in
 
   t = callPackage ../tools/misc/t { };
 
+  t_py = python3Packages.callPackage ../applications/misc/t_py { };
+
   t1utils = callPackage ../tools/misc/t1utils { };
 
   talkfilters = callPackage ../misc/talkfilters {};
