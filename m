From: "Sindre Devik" <sindre.devik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fava: 1.19 -> 1.21
Date: Mon, 14 Feb 2022 18:21:48 +0000
Message-ID: <160021.patch.583b77796f29@nixpkgs.nixlore.dev>
In-Reply-To: <160021@nixpkgs.nixlore.dev>
References: <160021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160021/commits/583b77796f292c35ce6fa9ae1169571f93c0ef30
X-GitHub-Login: tusj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/fava/default.nix    |  8 +++++---
 pkgs/applications/office/fava/setup.py.patch | 10 ++++++++++
 2 files changed, 15 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/applications/office/fava/setup.py.patch

diff --git a/pkgs/applications/office/fava/default.nix b/pkgs/applications/office/fava/default.nix
index 92f48eb91b82..1651386e5617 100644
--- a/pkgs/applications/office/fava/default.nix
+++ b/pkgs/applications/office/fava/default.nix
@@ -2,13 +2,15 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "fava";
-  version = "1.19";
+  version = "1.21";
 
   src = python3.pkgs.fetchPypi {
     inherit pname version;
-    sha256 = "def7c0210bf0ce8dfffdb46ce21b3efcf71eba5a4e903565258419e4c53c2d43";
+    sha256 = "d1a1422848e65e7eb275d80d322f6de2bcea1dc37b5412e8cf72c483d6a998d6";
   };
 
+  patches = [ ./setup.py.patch ];
+
   nativeBuildInputs = with python3.pkgs; [ setuptools-scm ];
 
   propagatedBuildInputs = with python3.pkgs; [
@@ -44,6 +46,6 @@ python3.pkgs.buildPythonApplication rec {
     homepage = "https://beancount.github.io/fava";
     changelog = "https://beancount.github.io/fava/changelog.html";
     license = licenses.mit;
-    maintainers = with maintainers; [ bhipple ];
+    maintainers = with maintainers; [ bhipple tusj ];
   };
 }
diff --git a/pkgs/applications/office/fava/setup.py.patch b/pkgs/applications/office/fava/setup.py.patch
new file mode 100644
index 000000000000..77089e871f1b
--- /dev/null
+++ b/pkgs/applications/office/fava/setup.py.patch
@@ -0,0 +1,10 @@
+diff --git a/setup.py b/setup.py
+new file mode 100644
+index 0000000..7f1a176
+--- /dev/null
++++ b/setup.py
+@@ -0,0 +1,4 @@
++from setuptools import setup
++
++if __name__ == "__main__":
++    setup()
