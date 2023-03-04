From: "SnIcK" <ido.samuelson@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] revchatgpt: add new package
Date: Sat, 04 Mar 2023 08:47:11 +0000
Message-ID: <219458.patch.3ff341e07005@nixpkgs.nixlore.dev>
In-Reply-To: <219458@nixpkgs.nixlore.dev>
References: <219458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219458/commits/3ff341e070053a9af164af8e9f913c8e19ac407e
X-GitHub-Login: i-am-logger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/revchatgpt/default.nix     | 26 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/development/python-modules/revchatgpt/default.nix

diff --git a/pkgs/development/python-modules/revchatgpt/default.nix b/pkgs/development/python-modules/revchatgpt/default.nix
new file mode 100644
index 000000000000..3b5fd24d93ef
--- /dev/null
+++ b/pkgs/development/python-modules/revchatgpt/default.nix
@@ -0,0 +1,26 @@
+{ buildPythonPackage, fetchPypi, python3, lib }:
+
+buildPythonPackage rec {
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
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 448172419da3..8cf89edd479e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10062,6 +10062,8 @@ self: super: with self; {
 
   retworkx = callPackage ../development/python-modules/retworkx { };
 
+  revchatgpt = callPackage ../development/python-modules/revchatgpt { };
+
   rfc3339 = callPackage ../development/python-modules/rfc3339 { };
 
   rfc3339-validator = callPackage ../development/python-modules/rfc3339-validator { };
