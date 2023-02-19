From: "Stanislav Asunkin" <1353637+stasjok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.ansible-compat: add missing dependencies
Date: Sun, 19 Feb 2023 13:05:45 +0000
Message-ID: <217148.patch.d51d8adcb7cd@nixpkgs.nixlore.dev>
In-Reply-To: <217148@nixpkgs.nixlore.dev>
References: <217148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217148/commits/d51d8adcb7cdc3a0ad94d747bf1a46979ddf1cc8
X-GitHub-Login: stasjok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ansible-compat/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/ansible-compat/default.nix b/pkgs/development/python-modules/ansible-compat/default.nix
index da022c1e7f19..8f6ec26fde14 100644
--- a/pkgs/development/python-modules/ansible-compat/default.nix
+++ b/pkgs/development/python-modules/ansible-compat/default.nix
@@ -3,6 +3,8 @@
 , fetchPypi
 , ansible-core
 , flaky
+, jsonschema
+, packaging
 , pytest-mock
 , pytestCheckHook
 , pyyaml
@@ -25,6 +27,9 @@ buildPythonPackage rec {
   ];
 
   propagatedBuildInputs = [
+    ansible-core
+    jsonschema
+    packaging
     pyyaml
     subprocess-tee
   ];
