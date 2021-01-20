From: "Jacek Generowicz" <jacg@my-post-office.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] Move pytest plugins from propagatedBuildInputs to checkInputs
Date: Wed, 20 Jan 2021 11:12:47 +0000
Message-ID: <110141.patch.63306d3ea509@nixpkgs.nixlore.dev>
In-Reply-To: <110141@nixpkgs.nixlore.dev>
References: <110141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110141/commits/63306d3ea509505685e0de18a0cfd97bda03503b
X-GitHub-Login: jacg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pytest-order/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pytest-order/default.nix b/pkgs/development/python-modules/pytest-order/default.nix
index 8ce365f4660b..bb3af6696a52 100644
--- a/pkgs/development/python-modules/pytest-order/default.nix
+++ b/pkgs/development/python-modules/pytest-order/default.nix
@@ -19,15 +19,15 @@ buildPythonPackage rec {
     sha256 = "1mfw2x8r5hn4g5cd6jca92lvqrd9297gsc5bvz18dzjlrm8zlycc";
   };
 
-  propagatedBuildInputs = [
-    pytest
+  propagatedBuildInputs = [ pytest ];
+
+  checkInputs = [
+    pytestCheckHook
     pytest-xdist
     pytest-dependency
     pytest-mock
   ];
 
-  checkInputs = [ pytestCheckHook ];
-
   meta = {
     description = "Pytest plugin that allows you to customize the order in which your tests are run";
     homepage = "https://github.com/mrbean-bremen/pytest-order";
