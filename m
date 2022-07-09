From: "snicket2100" <57048005+snicket2100@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pymodes: init at 2.11
Date: Sat, 09 Jul 2022 09:18:00 +0000
Message-ID: <180829.patch.80114324a7a3@nixpkgs.nixlore.dev>
In-Reply-To: <180829@nixpkgs.nixlore.dev>
References: <180829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180829/commits/80114324a7a3b049774b3c9c6bf49a315e6ada01
X-GitHub-Login: snicket2100
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pymodes/default.nix        | 36 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/development/python-modules/pymodes/default.nix

diff --git a/pkgs/development/python-modules/pymodes/default.nix b/pkgs/development/python-modules/pymodes/default.nix
new file mode 100644
index 000000000000..09a86acda2fe
--- /dev/null
+++ b/pkgs/development/python-modules/pymodes/default.nix
@@ -0,0 +1,36 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, buildPythonPackage
+, pythonOlder
+, pytest
+, numpy
+, pyzmq }:
+
+buildPythonPackage rec {
+  pname = "pymodes";
+  version = "2.11";
+
+  src = fetchFromGitHub {
+    owner = "junzis";
+    repo = "pyModeS";
+    rev = "b36540e2a17c49bf36bc824bc1e4488306d1a1a0";
+    sha256 = "1j8brmiz0pqiv9zy2fxg1w65n9pzfnbag54mqkg5yrvz25b93nba";
+  };
+
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
+
+  propagatedBuildInputs = [ numpy pyzmq ];
+
+  checkInputs = [ pytest ];
+  checkPhase = "pytest";
+
+  meta = with lib; {
+    description = "Python Mode-S and ADS-B Decoder";
+    homepage = "https://github.com/junzis/pyModeS";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ snicket2100 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d8ed29a77d09..7b5ced75d581 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8789,6 +8789,8 @@ in {
 
   pyinfra = callPackage ../development/python-modules/pyinfra { };
 
+  pymodes = callPackage ../development/python-modules/pymodes { };
+
   pytibber = callPackage ../development/python-modules/pytibber { };
 
   pytile = callPackage ../development/python-modules/pytile { };
