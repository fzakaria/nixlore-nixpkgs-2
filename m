From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] python3Packages.single-source: add missing checkInputs
Date: Sat, 24 Jun 2023 02:13:34 +0000
Message-ID: <239503.patch.64c36e596a33@nixpkgs.nixlore.dev>
In-Reply-To: <239503@nixpkgs.nixlore.dev>
References: <239503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239503/commits/64c36e596a332e8b782c1a57f13258422d686b28
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/single-source/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/single-source/default.nix b/pkgs/development/python-modules/single-source/default.nix
index 3bf2ff810d50..5c5e5b1c5d06 100644
--- a/pkgs/development/python-modules/single-source/default.nix
+++ b/pkgs/development/python-modules/single-source/default.nix
@@ -4,6 +4,7 @@
 , importlib-metadata
 , poetry-core
 , pytest-mock
+, toml
 , pytestCheckHook
 , pythonOlder
 }:
@@ -31,10 +32,14 @@ buildPythonPackage rec {
   ];
 
   nativeCheckInputs = [
-    pytest-mock
     pytestCheckHook
   ];
 
+  checkInputs = [
+    pytest-mock
+    toml
+  ];
+
   pythonImportsCheck = [
     "single_source"
   ];
@@ -44,6 +49,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/rabbit72/single-source";
     changelog = "https://github.com/rabbit72/single-source/releases/tag/v${version}";
     license = licenses.mit;
-    maintainers = with maintainers; [ ];
+    maintainers = with maintainers; [ nickcao ];
   };
 }
