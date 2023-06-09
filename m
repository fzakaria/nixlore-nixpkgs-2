From: "rayanpiro" <rubensangria@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] Adding dagger-io to python packages
Date: Fri, 09 Jun 2023 20:12:45 +0000
Message-ID: <236916.patch.e69e76da3a02@nixpkgs.nixlore.dev>
In-Reply-To: <236916@nixpkgs.nixlore.dev>
References: <236916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236916/commits/e69e76da3a02ba630667f855e74f548eeed07d62
X-GitHub-Login: rayanpiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/dagger-io/default.nix      | 60 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 62 insertions(+)
 create mode 100644 pkgs/development/python-modules/dagger-io/default.nix

diff --git a/pkgs/development/python-modules/dagger-io/default.nix b/pkgs/development/python-modules/dagger-io/default.nix
new file mode 100644
index 000000000000..38ac7c61fc12
--- /dev/null
+++ b/pkgs/development/python-modules/dagger-io/default.nix
@@ -0,0 +1,60 @@
+# pkgs = import (fetchTarball {
+# 	url = "https://github.com/NixOS/nixpkgs/archive/nixpkgs-unstable.tar.gz";
+# 	sha256 = "sha256:0s4hvb6zgbi3nqnh2r4q129q4672fv65cy02mxchddz7p5hg5sma";
+# }) {};
+
+{
+buildPythonPackage,
+fetchFromGitHub,
+pythonOlder,
+poetry-core,
+anyio,
+attrs,
+cattrs,
+graphql-core,
+gql,
+httpx,
+beartype,
+platformdirs,
+typing-extensions,
+rich,
+typer,
+strawberry-graphql,
+shellingham,
+colorama,
+} :
+
+buildPythonPackage rec {
+  pname = "dagger-io";
+  version = "v0.6.1";
+  format = "pyproject";
+
+  disabled = pythonOlder "3.10";
+  
+  src = fetchFromGitHub
+    {
+      owner = "dagger";
+      repo = "dagger";
+      rev = version;
+      sha256 = "sha256-9QQ6aDCkTWNq5KOSGF6FH6UQrOYa51ctW3CMcGrCJAQ=";
+    } + "/sdk/python";
+  doCheck = false;
+
+  propagatedBuildInputs = [
+    poetry-core
+    anyio
+    attrs
+    cattrs
+    graphql-core
+    gql
+    httpx
+    beartype
+    platformdirs
+    typing-extensions
+    rich
+    typer
+    strawberry-graphql
+    shellingham
+    colorama
+  ];
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c394e42aada2..a9955a8c3fdc 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2285,6 +2285,8 @@ self: super: with self; {
 
   daemonocle = callPackage ../development/python-modules/daemonocle { };
 
+  dagger-io = callPackage ../development/python-modules/dagger-io { };
+
   daiquiri = callPackage ../development/python-modules/daiquiri { };
 
   dalle-mini = callPackage ../development/python-modules/dalle-mini { };
