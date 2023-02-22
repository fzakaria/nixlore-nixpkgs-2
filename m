From: "SnIcK" <ido.samuelson@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] openaiauth: add new package
Date: Wed, 22 Feb 2023 01:27:56 +0000
Message-ID: <217609.patch.61dad95ffb28@nixpkgs.nixlore.dev>
In-Reply-To: <217609@nixpkgs.nixlore.dev>
References: <217609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217609/commits/61dad95ffb28e360a694bdc58e22e4a6fecaf048
X-GitHub-Login: i-am-logger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/openaiauth/default.nix     | 24 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/development/python-modules/openaiauth/default.nix

diff --git a/pkgs/development/python-modules/openaiauth/default.nix b/pkgs/development/python-modules/openaiauth/default.nix
new file mode 100644
index 000000000000..54b4d9d00cc4
--- /dev/null
+++ b/pkgs/development/python-modules/openaiauth/default.nix
@@ -0,0 +1,24 @@
+{ buildPythonPackage, fetchPypi, setuptools, requests, lib }:
+
+buildPythonPackage rec {
+  pname = "OpenAIAuth";
+  version = "0.3.2";
+
+  format = "setuptools";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "CPcBgGvxRO677EdPI3lNtJXkCW7el6N6N2GeaDo5ApU=";
+  };
+
+  buildInputs = [ setuptools ];
+
+  propagatedBuildInputs = [ requests ];
+
+  meta = with lib; {
+    description = "A Python library for authenticating with the OpenAI API.";
+    license = licenses.mit;
+    maintainers = with maintainers; [ realsnick ];
+    homepage = "https://github.com/acheong08/OpenAIAuth";
+  };
+}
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
