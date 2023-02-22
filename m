From: "SnIcK" <ido.samuelson@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] aishell: add new package
Date: Wed, 22 Feb 2023 01:28:00 +0000
Message-ID: <217609.patch.e6310d3aea41@nixpkgs.nixlore.dev>
In-Reply-To: <217609@nixpkgs.nixlore.dev>
References: <217609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217609/commits/e6310d3aea41e9444cbb1305ad86b9c4cc501c4c
X-GitHub-Login: i-am-logger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update pkgs/development/python-modules/aishell/default.nix

Update pkgs/development/python-modules/aishell/default.nix

fixed

added to all-packages.nix
---
 pkgs/tools/misc/aishell/default.nix | 37 +++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix     |  2 ++
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/tools/misc/aishell/default.nix

diff --git a/pkgs/tools/misc/aishell/default.nix b/pkgs/tools/misc/aishell/default.nix
new file mode 100644
index 000000000000..c83d1d6dd884
--- /dev/null
+++ b/pkgs/tools/misc/aishell/default.nix
@@ -0,0 +1,37 @@
+{ buildPythonApplication, fetchPypi, poetry-core, python3, lib }:
+
+buildPythonApplication rec {
+  pname = "aishell";
+  version = "2023.02.21";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "WesxMcxhD/uiIEj1UHOTbgF5gnvyG2DJtm8JRE/GDR0=";
+  };
+
+  nativeBuildInputs = [ poetry-core ];
+
+  propagatedBuildInputs = with python3.pkgs; [
+    python3
+    poetry-core
+    revchatgpt
+    typer
+    openai
+    pydantic
+    #    pyright
+  ];
+
+  checkInputs = with python3.pkgs; [
+    pytest
+    pytest-cov
+  ];
+
+  doCheck = false;
+
+  meta = with lib; {
+    description = "A simple Python code that connects to OpenAI's ChatGPT and executes the returned results";
+    license = licenses.mit;
+    maintainers = with maintainers; [ realsnick ];
+    homepage = "https://github.com/code-yeongyu/AiShell";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index dd58fe970659..62be64e19886 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -232,6 +232,8 @@ with pkgs;
 
   aether = callPackage ../applications/networking/aether { };
 
+  aishell = python3Packages.callPackage ../tools/misc/aishell { };
+
   alda = callPackage ../development/interpreters/alda { };
 
   align = callPackage ../tools/text/align { };
