From: "nicoo" <nicoo@debian.org>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_3/3]_mypy:_0.812_=E2=86=92_0.910?=
Date: Mon, 16 Aug 2021 11:44:52 +0000
Message-ID: <134312.patch.cb513bf91201@nixpkgs.nixlore.dev>
In-Reply-To: <134312@nixpkgs.nixlore.dev>
References: <134312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134312/commits/cb513bf91201375eefdae83c1add16dbc1203a25
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/mypy/default.nix b/pkgs/development/python-modules/mypy/default.nix
index dbbcb30ffcec..6439532fcd34 100644
--- a/pkgs/development/python-modules/mypy/default.nix
+++ b/pkgs/development/python-modules/mypy/default.nix
@@ -1,18 +1,19 @@
 { lib, stdenv, fetchPypi, buildPythonPackage, typed-ast, psutil, isPy3k
 , mypy-extensions
 , typing-extensions
+, toml, types-toml
 }:
 buildPythonPackage rec {
   pname = "mypy";
-  version = "0.812";
+  version = "0.910";
   disabled = !isPy3k;
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "069i9qnfanp7dn8df1vspnqb0flvsszzn22v00vj08nzlnd061yd";
+    sha256 = "0l31s5pr3j4xkqg44ac2q6s30srp7f3mlxzi32i33jvk4hq9hh3h";
   };
 
-  propagatedBuildInputs = [ typed-ast psutil mypy-extensions typing-extensions ];
+  propagatedBuildInputs = [ typed-ast psutil mypy-extensions typing-extensions toml types-toml ];
 
   # Tests not included in pip package.
   doCheck = false;
