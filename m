From: "Emily Trau" <me@angus.ws>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] python3Packages.egcd: init at 0.4.1
Date: Mon, 01 Aug 2022 11:19:18 +0000
Message-ID: <184550.patch.e388cd384421@nixpkgs.nixlore.dev>
In-Reply-To: <184550@nixpkgs.nixlore.dev>
References: <184550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184550/commits/e388cd3844211dac3c0d9823a9e0c45055eab593
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/egcd/default.nix           | 25 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/development/python-modules/egcd/default.nix

diff --git a/pkgs/development/python-modules/egcd/default.nix b/pkgs/development/python-modules/egcd/default.nix
new file mode 100644
index 000000000000..5eb9ed8aea2a
--- /dev/null
+++ b/pkgs/development/python-modules/egcd/default.nix
@@ -0,0 +1,25 @@
+{ lib, buildPythonPackage, fetchFromGitHub }:
+
+buildPythonPackage rec {
+  pname = "egcd";
+  version = "0.4.1";
+  format = "pyproject";
+
+  src = fetchFromGitHub {
+    owner = "lapets";
+    repo = pname;
+    rev = version;
+    sha256 = "I6bjW4TJIXsLvw12DB8oPpM+jSg02l/Lw7FAFu5/wWE=";
+  };
+
+  # Project doesn't contain tests
+  doCheck = false;
+  pythonImportsCheck = [ "egcd" ];
+
+  meta = with lib; {
+    description = "Pure-Python implementation of the extended Euclidean algorithm";
+    homepage = "https://github.com/lapets/egcd";
+    license = licenses.mit;
+    maintainers = with maintainers; [ emilytrau ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5122f35a058e..2e1ca428fff3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2750,6 +2750,8 @@ in {
 
   effect = callPackage ../development/python-modules/effect { };
 
+  egcd = callPackage ../development/python-modules/egcd { };
+
   eggdeps = callPackage ../development/python-modules/eggdeps { };
 
   einops = callPackage ../development/python-modules/einops { };
