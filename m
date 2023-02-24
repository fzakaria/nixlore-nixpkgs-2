From: "SnIcK" <ido.samuelson@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] aishell: add new package
Date: Fri, 24 Feb 2023 05:03:06 +0000
Message-ID: <217964.patch.7eddcff37c26@nixpkgs.nixlore.dev>
In-Reply-To: <217964@nixpkgs.nixlore.dev>
References: <217964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217964/commits/7eddcff37c26bfd7f806822ee957d0ef67d3a14b
X-GitHub-Login: i-am-logger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update pkgs/development/python-modules/aishell/default.nix

Update pkgs/development/python-modules/aishell/default.nix

fixed

added to all-packages.nix
---
 pkgs/tools/misc/aishell/default.nix | 43 +++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix     |  2 ++
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/tools/misc/aishell/default.nix

diff --git a/pkgs/tools/misc/aishell/default.nix b/pkgs/tools/misc/aishell/default.nix
new file mode 100644
index 000000000000..fbdf662c5364
--- /dev/null
+++ b/pkgs/tools/misc/aishell/default.nix
@@ -0,0 +1,43 @@
+{ lib
+, fetchFromGitHub
+, poetry-core
+, python3
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "aishell";
+  version = "2023.02.21";
+
+  src = fetchFromGitHub {
+    owner = "code-yeongyu";
+    repo = "AiShell";
+    rev = "89c945077373bc8e916ef542fdf936853ca4e9a6";
+    sha256 = "WesxMcxhD/uiIEj1UHOTbgF5gnvyG2DJtm8JRE/GDR0=";
+  };
+
+  nativeBuildInputs = [ poetry-core ];
+
+  propagatedBuildInputs = with python3.pkgs; [
+    python3
+    poetry
+    revchatgpt
+    typer
+    openai
+    pydantic
+    pyright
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
+    license = lib.licenses.mit;
+    maintainers = with maintainers; [ realsnick ];
+    homepage = "https://github.com/code-yeongyu/AiShell";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index dd58fe970659..bb6e6b62b140 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -232,6 +232,8 @@ with pkgs;
 
   aether = callPackage ../applications/networking/aether { };
 
+  aishell = callPackage ../tools/misc/aishell { };
+
   alda = callPackage ../development/interpreters/alda { };
 
   align = callPackage ../tools/text/align { };
