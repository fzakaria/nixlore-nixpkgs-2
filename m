From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ntlmrecon: add changelog to meta
Date: Wed, 07 Jun 2023 21:43:36 +0000
Message-ID: <236527.patch.400465427d6e@nixpkgs.nixlore.dev>
In-Reply-To: <236527@nixpkgs.nixlore.dev>
References: <236527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236527/commits/400465427d6e69f4b39cbcdc8be74b276e4ef369
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- add format
- remove disabled
---
 pkgs/tools/security/ntlmrecon/default.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/security/ntlmrecon/default.nix b/pkgs/tools/security/ntlmrecon/default.nix
index d24d4ed4d683..648e2d585e09 100644
--- a/pkgs/tools/security/ntlmrecon/default.nix
+++ b/pkgs/tools/security/ntlmrecon/default.nix
@@ -6,12 +6,12 @@
 python3.pkgs.buildPythonApplication rec {
   pname = "ntlmrecon";
   version = "0.4";
-  disabled = python3.pythonOlder "3.6";
+  format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "pwnfoo";
     repo = "NTLMRecon";
-    rev = "v-${version}";
+    rev = "refs/tags/v-${version}";
     sha256 = "0rrx49li2l9xlcax84qxjf60nbzp3fgq77c36yqmsp0pc9i89ah6";
   };
 
@@ -24,11 +24,15 @@ python3.pkgs.buildPythonApplication rec {
 
   # Project has no tests
   doCheck = false;
-  pythonImportsCheck = [ "ntlmrecon" ];
+
+  pythonImportsCheck = [
+    "ntlmrecon"
+  ];
 
   meta = with lib; {
     description = "Information enumerator for NTLM authentication enabled web endpoints";
     homepage = "https://github.com/pwnfoo/NTLMRecon";
+    changelog = "https://github.com/pwnfoo/NTLMRecon/releases/tag/v-${version}";
     license = with licenses; [ mit ];
     maintainers = with maintainers; [ fab ];
   };
