From: "ibizaman" <ibizapeanut@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nxt-python: init at 3.0.1
Date: Tue, 24 May 2022 00:25:04 +0000
Message-ID: <174212.patch.fb17a97f1728@nixpkgs.nixlore.dev>
In-Reply-To: <174212@nixpkgs.nixlore.dev>
References: <174212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174212/commits/fb17a97f1728cb59e24e4a88f641ee7208ba3ac0
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the latest version that works with python3.
---
 .../python-modules/nxt-python/default.nix     | 30 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/development/python-modules/nxt-python/default.nix

diff --git a/pkgs/development/python-modules/nxt-python/default.nix b/pkgs/development/python-modules/nxt-python/default.nix
new file mode 100644
index 000000000000..880111a4ed75
--- /dev/null
+++ b/pkgs/development/python-modules/nxt-python/default.nix
@@ -0,0 +1,30 @@
+{ lib
+, buildPythonPackage
+, fetchgit
+, isPy3k
+, pyusb
+, pybluez
+, pytest
+, git
+}:
+
+buildPythonPackage rec {
+  version = "3.0.1";
+  pname = "nxt-python";
+  format = "setuptools";
+
+  src = fetchgit {
+    url = "https://github.com/schodet/nxt-python.git";
+    rev = version;
+    sha256 = "004c0dr6767bjiddvp0pchcx05falhjzj33rkk03rrl0ha2nhxvz";
+  };
+
+  propagatedBuildInputs = [ pyusb pybluez pytest git ];
+
+  meta = with lib; {
+    description = "Python driver/interface for Lego Mindstorms NXT robot";
+    homepage = "https://github.com/schodet/nxt-python";
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ ibizaman ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index dd21231dfecd..2e5962f742de 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5858,6 +5858,8 @@ in {
 
   nvchecker = callPackage ../development/python-modules/nvchecker { };
 
+  nxt-python = callPackage ../development/python-modules/nxt-python { };
+
   python-nvd3 = callPackage ../development/python-modules/python-nvd3 { };
 
   py-deprecate = callPackage ../development/python-modules/py-deprecate { };
