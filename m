From: "Phillip Cloud" <417981+cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] jinja2-git: rename directory
Date: Thu, 19 Aug 2021 21:58:45 +0000
Message-ID: <134889.patch.479b48bd4db9@nixpkgs.nixlore.dev>
In-Reply-To: <134889@nixpkgs.nixlore.dev>
References: <134889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134889/commits/479b48bd4db94cb1a65e2556ea95f0040d114034
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/jinja2-git/default.nix     | 33 +++++++++++++++++++
 .../python-modules/jinja2_git/default.nix     | 33 -------------------
 2 files changed, 33 insertions(+), 33 deletions(-)
 create mode 100644 pkgs/development/python-modules/jinja2-git/default.nix
 delete mode 100644 pkgs/development/python-modules/jinja2_git/default.nix

diff --git a/pkgs/development/python-modules/jinja2-git/default.nix b/pkgs/development/python-modules/jinja2-git/default.nix
new file mode 100644
index 000000000000..59b34f6a4fb3
--- /dev/null
+++ b/pkgs/development/python-modules/jinja2-git/default.nix
@@ -0,0 +1,33 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, jinja2
+, poetry-core
+}:
+
+buildPythonPackage rec {
+  pname = "jinja2-git";
+  version = "unstable-2021-07-20";
+  format = "pyproject";
+
+  src = fetchFromGitHub {
+    owner = "wemake-services";
+    repo = "jinja2-git";
+    # this is master, we can't patch because of poetry.lock :(
+    # luckily, there appear to have been zero API changes since then, only
+    # dependency upgrades
+    rev = "c6d19b207eb6ac07182dc8fea35251d286c82512";
+    sha256 = "0yw0318w57ksn8azmdyk3zmyzfhw0k281fddnxyf4115bx3aph0g";
+  };
+
+  nativeBuildInputs = [ poetry-core ];
+  propagatedBuildInputs = [ jinja2 ];
+  pythonImportsCheck = [ "jinja2_git" ];
+
+  meta = with lib; {
+    homepage = "https://github.com/wemake-services/jinja2-git";
+    description = "Jinja2 extension to handle git-specific things";
+    license = licenses.mit;
+    maintainers = with maintainers; [ cpcloud ];
+  };
+}
diff --git a/pkgs/development/python-modules/jinja2_git/default.nix b/pkgs/development/python-modules/jinja2_git/default.nix
deleted file mode 100644
index 59b34f6a4fb3..000000000000
--- a/pkgs/development/python-modules/jinja2_git/default.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{ lib
-, buildPythonPackage
-, fetchFromGitHub
-, jinja2
-, poetry-core
-}:
-
-buildPythonPackage rec {
-  pname = "jinja2-git";
-  version = "unstable-2021-07-20";
-  format = "pyproject";
-
-  src = fetchFromGitHub {
-    owner = "wemake-services";
-    repo = "jinja2-git";
-    # this is master, we can't patch because of poetry.lock :(
-    # luckily, there appear to have been zero API changes since then, only
-    # dependency upgrades
-    rev = "c6d19b207eb6ac07182dc8fea35251d286c82512";
-    sha256 = "0yw0318w57ksn8azmdyk3zmyzfhw0k281fddnxyf4115bx3aph0g";
-  };
-
-  nativeBuildInputs = [ poetry-core ];
-  propagatedBuildInputs = [ jinja2 ];
-  pythonImportsCheck = [ "jinja2_git" ];
-
-  meta = with lib; {
-    homepage = "https://github.com/wemake-services/jinja2-git";
-    description = "Jinja2 extension to handle git-specific things";
-    license = licenses.mit;
-    maintainers = with maintainers; [ cpcloud ];
-  };
-}
