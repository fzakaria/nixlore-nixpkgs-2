From: "jacobi petrucciani" <j@cobi.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/13] python3Packages.quantiphy-eval: init at 0.5
Date: Thu, 22 Dec 2022 01:06:11 +0000
Message-ID: <207188.patch.0ed791f015fb@nixpkgs.nixlore.dev>
In-Reply-To: <207188@nixpkgs.nixlore.dev>
References: <207188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207188/commits/0ed791f015fb8584a6a78d73df63458cb3c5dbb0
X-GitHub-Login: jpetrucciani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/quantiphy-eval/default.nix | 39 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/development/python-modules/quantiphy-eval/default.nix

diff --git a/pkgs/development/python-modules/quantiphy-eval/default.nix b/pkgs/development/python-modules/quantiphy-eval/default.nix
new file mode 100644
index 000000000000..b89d85096eb1
--- /dev/null
+++ b/pkgs/development/python-modules/quantiphy-eval/default.nix
@@ -0,0 +1,39 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, inform
+, sly
+}:
+
+buildPythonPackage rec {
+  pname = "quantiphy-eval";
+  version = "0.5";
+
+  src = fetchFromGitHub {
+    owner = "KenKundert";
+    repo = "quantiphy_eval";
+    rev = "v${version}";
+    sha256 = "sha256-7VHcuINhe17lRNkHUnZkVOEtD6mVWk5gu0NbrLZwprg=";
+  };
+
+  format = "flit";
+  propagatedBuildInputs = [
+    inform
+    sly
+  ];
+
+  # this has a circular dependency on quantiphy
+  preBuild = ''
+    sed -i '/quantiphy>/d' ./pyproject.toml
+  '';
+
+  # tests require quantiphy import
+  doCheck = false;
+
+  meta = with lib; {
+    description = "QuantiPhy support for evals in-line";
+    homepage = "https://github.com/KenKundert/quantiphy_eval/";
+    license = licenses.mit;
+    maintainers = with maintainers; [ jpetrucciani ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 78018b8fac3e..02cfba1f0ef3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9589,6 +9589,8 @@ self: super: with self; {
 
   quantities = callPackage ../development/python-modules/quantities { };
 
+  quantiphy-eval = callPackage ../development/python-modules/quantiphy-eval { };
+
   quantum-gateway = callPackage ../development/python-modules/quantum-gateway { };
 
   querystring_parser = callPackage ../development/python-modules/querystring-parser { };
