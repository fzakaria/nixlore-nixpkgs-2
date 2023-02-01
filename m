From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pygments-style-github: init at 0.4
Date: Wed, 01 Feb 2023 17:05:25 +0000
Message-ID: <214015.patch.e29bc2e92d0e@nixpkgs.nixlore.dev>
In-Reply-To: <214015@nixpkgs.nixlore.dev>
References: <214015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214015/commits/e29bc2e92d0e533c7bd9149e0cb5d71a24642d70
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pygments-style-github/default.nix         | 25 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/development/python-modules/pygments-style-github/default.nix

diff --git a/pkgs/development/python-modules/pygments-style-github/default.nix b/pkgs/development/python-modules/pygments-style-github/default.nix
new file mode 100644
index 000000000000..918456774f57
--- /dev/null
+++ b/pkgs/development/python-modules/pygments-style-github/default.nix
@@ -0,0 +1,25 @@
+{ lib, buildPythonPackage, fetchPypi, pygments }:
+
+buildPythonPackage rec {
+  pname = "pygments-style-github";
+  version = "0.4";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-D8q9IxR9VMhiQPYhZ4xTyZin3vqg0naRHB8t7wpF9Kc=";
+  };
+
+  # no tests exist on upstream repo
+  doCheck = false;
+
+  propagatedBuildInputs = [ pygments ];
+
+  pythonImportsCheck = [ "pygments_style_github" ];
+
+  meta = with lib; {
+    description = "A port of the github color scheme for pygments";
+    homepage = "https://github.com/hugomaiavieira/pygments-style-github";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ drupol ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9a0cc4e466c0..72692fdc3a60 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7186,6 +7186,8 @@ self: super: with self; {
 
   pyfreedompro = callPackage ../development/python-modules/pyfreedompro { };
 
+  pygments-style-github = callPackage ../development/python-modules/pygments-style-github { };
+
   pygti = callPackage ../development/python-modules/pygti { };
 
   pyheos = callPackage ../development/python-modules/pyheos { };
