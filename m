From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python3Packages.nbclient: 0.7.2 -> 0.7.3, fix tests
Date: Tue, 29 Nov 2022 16:34:14 +0000
Message-ID: <203626.patch.b657d7357d89@nixpkgs.nixlore.dev>
In-Reply-To: <203626@nixpkgs.nixlore.dev>
References: <203626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203626/commits/b657d7357d89709690a6faf6b281b8d2c1cee059
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nbclient/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/nbclient/default.nix b/pkgs/development/python-modules/nbclient/default.nix
index e5e19c0a42a1..7e59587050b7 100644
--- a/pkgs/development/python-modules/nbclient/default.nix
+++ b/pkgs/development/python-modules/nbclient/default.nix
@@ -16,11 +16,12 @@
 , testpath
 , traitlets
 , xmltodict
+, flaky
 }:
 
 let nbclient = buildPythonPackage rec {
   pname = "nbclient";
-  version = "0.7.2";
+  version = "0.7.3";
   format = "pyproject";
 
   disabled = pythonOlder "3.7";
@@ -29,7 +30,7 @@ let nbclient = buildPythonPackage rec {
     owner = "jupyter";
     repo = pname;
     rev = "refs/tags/v${version}";
-    hash = "sha256-2H6Oi1tK/GrtfMTR1j12tZdRzQkFUxXzMSpfCtGPyWE=";
+    hash = "sha256-XUHbwDycxOhGLkVgerJQkUCZDjmpcBk5TcI4B2Hka2E=";
   };
 
   nativeBuildInputs = [
@@ -56,6 +57,7 @@ let nbclient = buildPythonPackage rec {
     pytestCheckHook
     testpath
     xmltodict
+    flaky
   ];
 
   preCheck = ''
