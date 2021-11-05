From: "Zhong Jianxin" <azuwis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ansible-lint: Fix build when home dir of build user is not writable
Date: Fri, 05 Nov 2021 16:48:56 +0000
Message-ID: <144764.patch.dab61da7cf4c@nixpkgs.nixlore.dev>
In-Reply-To: <144764@nixpkgs.nixlore.dev>
References: <144764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144764/commits/dab61da7cf4c7ca39a47193ad63300de31042dcf
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The modified HOME env var get cleared by upstream test code, when the
original home dir of build user is not writable, some tests fail.
---
 .../python-modules/ansible-lint/default.nix          |  2 ++
 .../python-modules/ansible-lint/safe-env-vars.patch  | 12 ++++++++++++
 2 files changed, 14 insertions(+)
 create mode 100644 pkgs/development/python-modules/ansible-lint/safe-env-vars.patch

diff --git a/pkgs/development/python-modules/ansible-lint/default.nix b/pkgs/development/python-modules/ansible-lint/default.nix
index 9962ebdc491f..2a808c57029a 100644
--- a/pkgs/development/python-modules/ansible-lint/default.nix
+++ b/pkgs/development/python-modules/ansible-lint/default.nix
@@ -27,6 +27,8 @@ buildPythonPackage rec {
     sha256 = "sha256-1krKWcjYllQdN5uSBbISa4UQiKqwosLKsZ/3SxhM3xw=";
   };
 
+  patches = [ ./safe-env-vars.patch ];
+
   nativeBuildInputs = [
     setuptools-scm
   ];
diff --git a/pkgs/development/python-modules/ansible-lint/safe-env-vars.patch b/pkgs/development/python-modules/ansible-lint/safe-env-vars.patch
new file mode 100644
index 000000000000..f3e68924e809
--- /dev/null
+++ b/pkgs/development/python-modules/ansible-lint/safe-env-vars.patch
@@ -0,0 +1,12 @@
+diff --git a/src/ansiblelint/testing/__init__.py b/src/ansiblelint/testing/__init__.py
+index aa1ae1d..8c944e9 100644
+--- a/src/ansiblelint/testing/__init__.py
++++ b/src/ansiblelint/testing/__init__.py
+@@ -87,6 +87,7 @@ def run_ansible_lint(
+     # pollute the env, causing weird behaviors, so we pass only a safe list of
+     # vars.
+     safe_list = [
++        'HOME',
+         'LANG',
+         'LC_ALL',
+         'LC_CTYPE',
