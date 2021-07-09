From: "Michael Thomas" <michaelhthomas@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] md-tangle: init at 1.9.1
Date: Fri, 09 Jul 2021 19:19:28 +0000
Message-ID: <129785.patch.68ab64ca7769@nixpkgs.nixlore.dev>
In-Reply-To: <129785@nixpkgs.nixlore.dev>
References: <129785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129785/commits/68ab64ca776941cc0c682219fbcad854e15012c4
X-GitHub-Login: michaelhthomas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/md-tangle/default.nix | 27 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 ++
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/development/tools/md-tangle/default.nix

diff --git a/pkgs/development/tools/md-tangle/default.nix b/pkgs/development/tools/md-tangle/default.nix
new file mode 100644
index 000000000000..0597b5ec9ef4
--- /dev/null
+++ b/pkgs/development/tools/md-tangle/default.nix
@@ -0,0 +1,27 @@
+{ lib, python3Packages, fetchFromGitHub }:
+
+with python3Packages;
+
+buildPythonApplication rec {
+  pname = "md-tangle";
+  version = "1.3.0";
+  doCheck = false;
+
+  src = fetchFromGitHub {
+    owner = "joakimmj";
+    repo = "md-tangle";
+    rev = "v${version}";
+    sha256 = "1xsqbq7kbgq5r050b07ixfn5v0w61a8nwd9d0vbbyjqgc8i6m6c6";
+  };
+
+  propagatedBuildInputs = [
+    setuptools
+  ];
+
+  meta = with lib; {
+    description = "Generates (\"tangles\") source code from Markdown documents";
+    homepage = "https://github.com/joakimmj/md-tangle";
+    license = licenses.mit;
+    maintainers = with maintainers; [ michaelhthomas ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0a5e28631f8d..03127320a8e2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13828,6 +13828,8 @@ in
 
   mbed-cli = callPackage ../development/tools/mbed-cli { };
 
+  md-tangle = callPackage ../development/tools/md-tangle { };
+
   mdl = callPackage ../development/tools/misc/mdl { };
 
   python-language-server = callPackage ../development/dotnet-modules/python-language-server {
