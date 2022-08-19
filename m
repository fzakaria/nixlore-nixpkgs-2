From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Apply suggestions from code review
Date: Fri, 19 Aug 2022 23:48:23 +0000
Message-ID: <187533.patch.406d2283ccc7@nixpkgs.nixlore.dev>
In-Reply-To: <187533@nixpkgs.nixlore.dev>
References: <187533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187533/commits/406d2283ccc78bc036b1a108e2356c88ae6da341
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/betterproto/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/betterproto/default.nix b/pkgs/development/python-modules/betterproto/default.nix
index 44f578d07ec0..2f6ba2e29a23 100644
--- a/pkgs/development/python-modules/betterproto/default.nix
+++ b/pkgs/development/python-modules/betterproto/default.nix
@@ -9,13 +9,14 @@
 , black
 , jinja2
 , isort
-, python3
+, python
 , pytestCheckHook
 , pytest-asyncio
 , pytest-mock
 , tomlkit
 , grpcio-tools
 }:
+
 buildPythonPackage rec {
   pname = "betterproto";
   version = "2.0.0b5";
@@ -58,7 +59,7 @@ buildPythonPackage rec {
   # the protoc-gen-python_betterproto script from the packge to be on PATH.
   preCheck = ''
     export PATH=$PATH:$out/bin
-    ${python3.interpreter} -m tests.generate
+    ${python.interpreter} -m tests.generate
   '';
 
   meta = with lib; {
