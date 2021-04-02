From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python3Packages.ansible: split out 2.9 due to packaging changes in 2.10
Date: Fri, 02 Apr 2021 00:07:34 +0000
Message-ID: <118290.patch.519bb80950dc@nixpkgs.nixlore.dev>
In-Reply-To: <118290@nixpkgs.nixlore.dev>
References: <118290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118290/commits/519bb80950dcaa8af8e463b8f944b04b127b52b1
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ansible/2.9.nix            | 58 +++++++++++++++++++
 pkgs/tools/admin/ansible/default.nix          |  4 +-
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 62 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/development/python-modules/ansible/2.9.nix

diff --git a/pkgs/development/python-modules/ansible/2.9.nix b/pkgs/development/python-modules/ansible/2.9.nix
new file mode 100644
index 000000000000..5bba6295e377
--- /dev/null
+++ b/pkgs/development/python-modules/ansible/2.9.nix
@@ -0,0 +1,58 @@
+{ lib
+, fetchFromGitHub
+, buildPythonPackage
+, pycrypto
+, paramiko
+, jinja2
+, pyyaml
+, httplib2
+, six
+, netaddr
+, dnspython
+, jmespath
+, dopy
+, ncclient
+, installShellFiles
+, windowsSupport ? false
+, pywinrm
+}:
+
+buildPythonPackage rec {
+  pname = "ansible";
+  version = "2.9.12";
+
+  src = fetchFromGitHub {
+    owner = "ansible";
+    repo = "ansible";
+    rev = "v${version}";
+    sha256 = "0c794k0cyl54807sh9in0l942ah6g6wlz5kf3qvy5lhd581zlgyb";
+  };
+
+  postPatch = ''
+    # ansible-connection is wrapped, so make sure it's not passed
+    # through the python interpreter.
+    sed -i "s/\[python, /[/" lib/ansible/executor/task_executor.py
+  '';
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  propagatedBuildInputs = [
+    pycrypto paramiko jinja2 pyyaml httplib2
+    six netaddr dnspython jmespath dopy ncclient
+  ] ++ lib.optional windowsSupport pywinrm;
+
+  # difficult to test
+  doCheck = false;
+
+  postInstall = ''
+    installManPage docs/man/man*/*
+  '';
+
+  meta = with lib; {
+    homepage = "https://www.ansible.com";
+    description = "Radically simple IT automation";
+    license = with licenses; [ gpl3Plus ];
+    maintainers = with maintainers; [ joamaki costrouc hexa ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/tools/admin/ansible/default.nix b/pkgs/tools/admin/ansible/default.nix
index 58b2852baca3..21ff23cc6eb0 100644
--- a/pkgs/tools/admin/ansible/default.nix
+++ b/pkgs/tools/admin/ansible/default.nix
@@ -18,9 +18,9 @@ rec {
     };
   }));
 
-  ansible_2_9 = python3Packages.toPythonApplication python3Packages.ansible;
+  ansible_2_9 = python3Packages.toPythonApplication python3Packages.ansible_2_9;
 
-  ansible_2_8 = python3Packages.toPythonApplication (python3Packages.ansible.overridePythonAttrs (old: rec {
+  ansible_2_8 = python3Packages.toPythonApplication (python3Packages.ansible_2_9.overridePythonAttrs (old: rec {
     pname = "ansible";
     version = "2.8.14";
 
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3503c37f5e71..347a18c46715 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -390,6 +390,8 @@ in {
 
   ansible = callPackage ../development/python-modules/ansible { };
 
+  ansible_2_9 = callPackage ../development/python-modules/ansible/2.9.nix { };
+
   ansible-kernel = callPackage ../development/python-modules/ansible-kernel { };
 
   ansible-lint = callPackage ../development/python-modules/ansible-lint { };
