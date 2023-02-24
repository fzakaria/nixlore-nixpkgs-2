From: "SnIcK" <ido.samuelson@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] revChatGPT: add new package
Date: Fri, 24 Feb 2023 05:03:07 +0000
Message-ID: <217964.patch.20684c933df8@nixpkgs.nixlore.dev>
In-Reply-To: <217964@nixpkgs.nixlore.dev>
References: <217964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217964/commits/20684c933df823a77e311cf3ee676a77765e013b
X-GitHub-Login: i-am-logger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/aishell/default.nix    | 43 --------------------------
 pkgs/tools/misc/revchatgpt/default.nix | 27 ++++++++++++++++
 pkgs/top-level/all-packages.nix        |  2 +-
 pkgs/top-level/python-packages.nix     |  2 ++
 4 files changed, 30 insertions(+), 44 deletions(-)
 delete mode 100644 pkgs/tools/misc/aishell/default.nix
 create mode 100644 pkgs/tools/misc/revchatgpt/default.nix

diff --git a/pkgs/tools/misc/aishell/default.nix b/pkgs/tools/misc/aishell/default.nix
deleted file mode 100644
index fbdf662c5364..000000000000
--- a/pkgs/tools/misc/aishell/default.nix
+++ /dev/null
@@ -1,43 +0,0 @@
-{ lib
-, fetchFromGitHub
-, poetry-core
-, python3
-}:
-
-python3.pkgs.buildPythonApplication rec {
-  pname = "aishell";
-  version = "2023.02.21";
-
-  src = fetchFromGitHub {
-    owner = "code-yeongyu";
-    repo = "AiShell";
-    rev = "89c945077373bc8e916ef542fdf936853ca4e9a6";
-    sha256 = "WesxMcxhD/uiIEj1UHOTbgF5gnvyG2DJtm8JRE/GDR0=";
-  };
-
-  nativeBuildInputs = [ poetry-core ];
-
-  propagatedBuildInputs = with python3.pkgs; [
-    python3
-    poetry
-    revchatgpt
-    typer
-    openai
-    pydantic
-    pyright
-  ];
-
-  checkInputs = with python3.pkgs; [
-    pytest
-    pytest-cov
-  ];
-
-  doCheck = false;
-
-  meta = with lib; {
-    description = "A simple Python code that connects to OpenAI's ChatGPT and executes the returned results";
-    license = lib.licenses.mit;
-    maintainers = with maintainers; [ realsnick ];
-    homepage = "https://github.com/code-yeongyu/AiShell";
-  };
-}
diff --git a/pkgs/tools/misc/revchatgpt/default.nix b/pkgs/tools/misc/revchatgpt/default.nix
new file mode 100644
index 000000000000..80b763d8404d
--- /dev/null
+++ b/pkgs/tools/misc/revchatgpt/default.nix
@@ -0,0 +1,27 @@
+{ fetchPypi, python3, lib }:
+
+python3.pkgs.buildPythonPackage rec {
+  pname = "revChatGPT";
+  version = "2.3.5";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-UpuAZBX2I34OeigMMm9Tv5lIuOT5W+lgXU3ylfnbWAU=";
+  };
+
+  checkPhase = "echo 'No tests'";
+
+  buildInputs = [ python3.pkgs.setuptools ];
+
+  propagatedBuildInputs = with python3.pkgs; [
+    requests
+    openaiauth
+  ];
+
+  meta = with lib; {
+    description = "A conversational chatbot built using GPT models from Hugging Face Transformers.";
+    homepage = "https://github.com/realsnick/revchatgpt";
+    license = licenses.mit;
+    maintainers = with maintainers; [ realsnick ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bb6e6b62b140..a57d5b7681ee 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -232,7 +232,7 @@ with pkgs;
 
   aether = callPackage ../applications/networking/aether { };
 
-  aishell = callPackage ../tools/misc/aishell { };
+  revchatgpt = callPackage ../tools/misc/revchatgpt {  };
 
   alda = callPackage ../development/interpreters/alda { };
 
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index bfbfb1504357..bfbfa2959b6c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7086,6 +7086,8 @@ self: super: with self; {
 
   openai = callPackage ../development/python-modules/openai { };
 
+  openaiauth = callPackage ../development/python-modules/openaiauth { };
+
   openapi-core = callPackage ../development/python-modules/openapi-core { };
 
   overly = callPackage ../development/python-modules/overly { };
