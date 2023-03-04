From: "SnIcK" <ido.samuelson@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.revchatgpt: init at 3.1.0
Date: Sat, 04 Mar 2023 14:49:00 +0000
Message-ID: <219506.patch.e2e2bb584a6e@nixpkgs.nixlore.dev>
In-Reply-To: <219506@nixpkgs.nixlore.dev>
References: <219506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219506/commits/e2e2bb584a6e9dc740a1fe259bb37b4ce1d6daba
X-GitHub-Login: i-am-logger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/revchatgpt/default.nix     | 28 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/development/python-modules/revchatgpt/default.nix

diff --git a/pkgs/development/python-modules/revchatgpt/default.nix b/pkgs/development/python-modules/revchatgpt/default.nix
new file mode 100644
index 000000000000..e02dc1012709
--- /dev/null
+++ b/pkgs/development/python-modules/revchatgpt/default.nix
@@ -0,0 +1,28 @@
+{ buildPythonPackage, fetchPypi, setuptools, python3Packages, lib }:
+
+buildPythonPackage rec {
+  pname = "revChatGPT";
+  version = "3.1.0";
+
+  format = "setuptools";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-jC5/M0ni9oHXOFvH7mLhW7qAnA9tcSWH9P+ptfqsU/w=";
+  };
+
+  buildInputs = [ setuptools ];
+
+  propagatedBuildInputs = with python3Packages; [
+    openaiauth
+    requests
+    httpx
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
index bfbfa2959b6c..5e635de91633 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10055,6 +10055,8 @@ self: super: with self; {
 
   retworkx = callPackage ../development/python-modules/retworkx { };
 
+  revchatgpt = callPackage ../development/python-modules/revchatgpt {  };
+
   rfc3339 = callPackage ../development/python-modules/rfc3339 { };
 
   rfc3339-validator = callPackage ../development/python-modules/rfc3339-validator { };
