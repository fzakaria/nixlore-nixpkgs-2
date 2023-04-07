From: "Ilan Joselevich" <personal@ilanjoselevich.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.calysto-scheme: init at 1.4.7
Date: Fri, 07 Apr 2023 17:27:00 +0000
Message-ID: <225187.patch.0ccf77ddcda8@nixpkgs.nixlore.dev>
In-Reply-To: <225187@nixpkgs.nixlore.dev>
References: <225187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225187/commits/0ccf77ddcda8d00a3ecba75cf58e3d7cd1d3e6aa
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/calysto-scheme/default.nix | 32 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/development/python-modules/calysto-scheme/default.nix

diff --git a/pkgs/development/python-modules/calysto-scheme/default.nix b/pkgs/development/python-modules/calysto-scheme/default.nix
new file mode 100644
index 000000000000..a61c2ec18ff2
--- /dev/null
+++ b/pkgs/development/python-modules/calysto-scheme/default.nix
@@ -0,0 +1,32 @@
+{ lib
+, python3
+, fetchFromGitHub
+}:
+
+python3.pkgs.buildPythonPackage rec {
+  pname = "calysto-scheme";
+  version = "1.4.7";
+  format = "setuptools";
+
+  src = fetchFromGitHub {
+    owner = "Calysto";
+    repo = "calysto_scheme";
+    rev = "v${version}";
+    hash = "sha256-5InImTbucggjf/tl8K31ZtLrwu5hqvggl7sYb0eqIEg=";
+  };
+
+  propagatedBuildInputs = with python3.pkgs; [
+    yasi
+    metakernel
+  ];
+
+  pythonImportsCheck = [ "calysto_scheme" ];
+
+  meta = with lib; {
+    description = "A Scheme kernel for Jupyter that can use Python libraries";
+    homepage = "https://github.com/Calysto/calysto_scheme";
+    changelog = "https://github.com/Calysto/calysto_scheme/blob/${src.rev}/ChangeLog.md";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ kranzes ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f407cac8f27d..91ad3ac0646e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1589,6 +1589,8 @@ self: super: with self; {
 
   calysto = callPackage ../development/python-modules/calysto { };
 
+  calysto-scheme = callPackage ../development/python-modules/calysto-scheme { };
+
   camel-converter = callPackage ../development/python-modules/camel-converter { };
 
   can = callPackage ../development/python-modules/can { };
