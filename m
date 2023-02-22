From: "SnIcK" <ido.samuelson@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python3Packages.revchatgpt: init at 3.0.9
Date: Wed, 22 Feb 2023 01:27:57 +0000
Message-ID: <217609.patch.47693f0bd296@nixpkgs.nixlore.dev>
In-Reply-To: <217609@nixpkgs.nixlore.dev>
References: <217609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217609/commits/47693f0bd29605affa99c4de653e7f618428162e
X-GitHub-Login: i-am-logger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/revchatgpt/default.nix     | 29 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/development/python-modules/revchatgpt/default.nix

diff --git a/pkgs/development/python-modules/revchatgpt/default.nix b/pkgs/development/python-modules/revchatgpt/default.nix
new file mode 100644
index 000000000000..4a9c8df56cf4
--- /dev/null
+++ b/pkgs/development/python-modules/revchatgpt/default.nix
@@ -0,0 +1,29 @@
+{ fetchPypi, python3, lib }:
+
+python3.pkgs.buildPythonPackage rec {
+  pname = "revChatGPT";
+  version = "3.0.9";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-QBfLVgNzE969+pW6WXqLt6pmCQjqKs8a/5JSokYo4lA=";
+  };
+
+  checkPhase = "echo 'No tests'";
+
+  buildInputs = [ python3.pkgs.setuptools ];
+
+  propagatedBuildInputs = with python3.pkgs; [
+    openaiauth
+    requests
+    #    asyncio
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
