From: =?utf-8?q?Robert_Sch=C3=BCtz?= <dev@schuetz-co.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] radicale: 3.0.5 -> 3.0.6
Date: Sat, 16 Jan 2021 10:04:43 +0000
Message-ID: <109504.patch.470fc224b7d2@nixpkgs.nixlore.dev>
In-Reply-To: <109504@nixpkgs.nixlore.dev>
References: <109504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109504/commits/470fc224b7d2558bbf2634fbd01fee73613b765c
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/radicale/3.x.nix | 15 ++++++---------
 1 file changed, 6 insertions(+), 9 deletions(-)

diff --git a/pkgs/servers/radicale/3.x.nix b/pkgs/servers/radicale/3.x.nix
index 4b49b1e40c82..bd781d869e96 100644
--- a/pkgs/servers/radicale/3.x.nix
+++ b/pkgs/servers/radicale/3.x.nix
@@ -1,15 +1,12 @@
-{ lib, python3, fetchFromGitHub }:
+{ lib, python3 }:
 
 python3.pkgs.buildPythonApplication rec {
-  pname = "radicale";
-  version = "3.0.5";
+  pname = "Radicale";
+  version = "3.0.6";
 
-  # No tests in PyPI tarball
-  src = fetchFromGitHub {
-    owner = "Kozea";
-    repo = "Radicale";
-    rev = version;
-    sha256 = "0w8qkjm7b62cr49dbis41kvv3179sfmvvzlhlc0rbqss6vmwbq4p";
+  src = python3.pkgs.fetchPypi {
+    inherit pname version;
+    sha256 = "a9433d3df97135d9c02cec8dde4199444daf1b73ad161ded398d67b8e629fdc6";
   };
 
   propagatedBuildInputs = with python3.pkgs; [
