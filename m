From: "Theodore Ni" <3806110+tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cve-bin-tool: add wheel dependency to pinned packaging
Date: Thu, 17 Aug 2023 23:21:20 +0000
Message-ID: <249842.patch.ca5c18110767@nixpkgs.nixlore.dev>
In-Reply-To: <249842@nixpkgs.nixlore.dev>
References: <249842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249842/commits/ca5c18110767a5ac3b23c7c93ba7adb38adc7378
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/cve-bin-tool/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/tools/security/cve-bin-tool/default.nix b/pkgs/tools/security/cve-bin-tool/default.nix
index 7b0cda0b7382..88b52da21eb3 100644
--- a/pkgs/tools/security/cve-bin-tool/default.nix
+++ b/pkgs/tools/security/cve-bin-tool/default.nix
@@ -36,6 +36,7 @@
 , buildPythonPackage
 , pretend
 , pythonOlder
+, wheel
 }:
 
 let
@@ -52,6 +53,7 @@ let
     };
     nativeBuildInputs = [
       setuptools
+      wheel
     ];
     propagatedBuildInputs = [
       pyparsing
@@ -68,6 +70,7 @@ in
 buildPythonApplication rec {
   pname = "cve-bin-tool";
   version = "3.2";
+  format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "intel";
