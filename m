From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] python3Packages.opentelemetry-api: relax dependency on importlib-metadata
Date: Sat, 24 Jun 2023 02:13:31 +0000
Message-ID: <239503.patch.2b502b2d0de2@nixpkgs.nixlore.dev>
In-Reply-To: <239503@nixpkgs.nixlore.dev>
References: <239503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239503/commits/2b502b2d0de289451b8c19d9c4fde8534bdccf0b
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/opentelemetry-api/default.nix            | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/opentelemetry-api/default.nix b/pkgs/development/python-modules/opentelemetry-api/default.nix
index c38fb19faf36..60b324f06716 100644
--- a/pkgs/development/python-modules/opentelemetry-api/default.nix
+++ b/pkgs/development/python-modules/opentelemetry-api/default.nix
@@ -1,6 +1,7 @@
 { lib
 , buildPythonPackage
 , pythonOlder
+, pythonRelaxDepsHook
 , fetchFromGitHub
 , deprecated
 , hatchling
@@ -28,6 +29,11 @@ let
 
     nativeBuildInputs = [
       hatchling
+      pythonRelaxDepsHook
+    ];
+
+    pythonRelaxDeps = [
+      "importlib-metadata"
     ];
 
     propagatedBuildInputs = [
