From: "nkalupahana" <avishkank@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/23] python3Packages.colcon-zsh: init at 0.4.0
Date: Mon, 06 Dec 2021 19:46:10 +0000
Message-ID: <149113.patch.7bf3de09185e@nixpkgs.nixlore.dev>
In-Reply-To: <149113@nixpkgs.nixlore.dev>
References: <149113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149113/commits/7bf3de09185ed7704b33fef7b5fbf00f601803b0
X-GitHub-Login: nkalupahana
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/colcon-zsh/default.nix     | 25 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/development/python-modules/colcon-zsh/default.nix

diff --git a/pkgs/development/python-modules/colcon-zsh/default.nix b/pkgs/development/python-modules/colcon-zsh/default.nix
new file mode 100644
index 000000000000..7dd3612ff524
--- /dev/null
+++ b/pkgs/development/python-modules/colcon-zsh/default.nix
@@ -0,0 +1,25 @@
+{ lib, fetchgit, buildPythonPackage, colcon-core }:
+
+buildPythonPackage rec {
+  pname = "colcon-zsh";
+  version = "0.4.0";
+  src = fetchgit {
+    url = "https://github.com/colcon/colcon-zsh.git";
+    rev = "refs/tags/${version}";
+    deepClone = true;
+    sha256 = "vQJdQMGQGyaLLU6ZctTcxLWFCETi1TiPLGUQPQrVAOk=";
+  };
+
+  propagatedBuildInputs = [ colcon-core ];
+
+  # Tests are disabled because the only
+  # tests are flake8 and spellcheck, which aren't functional tests
+  doCheck = false;
+
+  meta = with lib; {
+    homepage = "https://github.com/colcon/colcon-zsh";
+    description = "An extension for colcon-core to provide Z shell scripts.";
+    maintainers = with maintainers; [ nkalupahana ];
+    license = licenses.asl20;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 10263cf4a8d5..9359a7fcfc32 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1713,6 +1713,8 @@ in {
 
   colcon-test-result = callPackage ../development/python-modules/colcon-test-result { };
 
+  colcon-zsh = callPackage ../development/python-modules/colcon-zsh { };
+
   collections-extended = callPackage ../development/python-modules/collections-extended { };
 
   colorama = callPackage ../development/python-modules/colorama { };
