From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mitmproxy2swagger: 0.8.1 -> 0.8.2
Date: Mon, 13 Mar 2023 20:55:47 +0000
Message-ID: <221061.patch.0ff6929661f2@nixpkgs.nixlore.dev>
In-Reply-To: <221061@nixpkgs.nixlore.dev>
References: <221061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221061/commits/0ff6929661f2a913cbe9391bd6e8c2fd3b00d397
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/alufers/mitmproxy2swagger/compare/refs/tags/0.8.1...0.8.2

Changelog: https://github.com/alufers/mitmproxy2swagger/releases/tag/0.8.2
---
 .../security/mitmproxy2swagger/default.nix    | 25 ++++---------------
 1 file changed, 5 insertions(+), 20 deletions(-)

diff --git a/pkgs/tools/security/mitmproxy2swagger/default.nix b/pkgs/tools/security/mitmproxy2swagger/default.nix
index 5e7e283f8e42..54af57873b26 100644
--- a/pkgs/tools/security/mitmproxy2swagger/default.nix
+++ b/pkgs/tools/security/mitmproxy2swagger/default.nix
@@ -3,38 +3,23 @@
 , python3
 }:
 
-let
-  python = python3.override {
-    packageOverrides = final: prev: {
-      # https://github.com/alufers/mitmproxy2swagger/issues/27
-      json-stream = prev.json-stream.overridePythonAttrs (old: rec {
-        version = "1.5.1";
-        src = old.src.override {
-          inherit version;
-          hash = "sha256-htajifmbXtivUwsORzBzJA68nJCACcL75kiBysVYCxY=";
-        };
-      });
-    };
-  };
-in
-
-python.pkgs.buildPythonApplication rec {
+python3.pkgs.buildPythonApplication rec {
   pname = "mitmproxy2swagger";
-  version = "0.8.1";
+  version = "0.8.2";
   format = "pyproject";
 
   src = fetchFromGitHub {
     owner = "alufers";
     repo = pname;
     rev = "refs/tags/${version}";
-    hash = "sha256-F/25fVNM3ZSYqg6oeKT/PxCXBB3z5INBKMqYGAbFiQM=";
+    hash = "sha256-w9Jbtf/BFkr2qEVqpxkRkQ1ve5o77Mhs0kGwdG5ucKI=";
   };
 
-  nativeBuildInputs = with python.pkgs; [
+  nativeBuildInputs = with python3.pkgs; [
     poetry-core
   ];
 
-  propagatedBuildInputs = with python.pkgs; [
+  propagatedBuildInputs = with python3.pkgs; [
     json-stream
     mitmproxy
     ruamel-yaml
