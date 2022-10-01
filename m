From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python310Packages.weconnect: handle extra dependencies
Date: Sat, 01 Oct 2022 09:38:15 +0000
Message-ID: <193883.patch.7921ab6a2c85@nixpkgs.nixlore.dev>
In-Reply-To: <193883@nixpkgs.nixlore.dev>
References: <193883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193883/commits/7921ab6a2c85b908e5926cb0db34a567868bf8ad
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/weconnect/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/weconnect/default.nix b/pkgs/development/python-modules/weconnect/default.nix
index 8f09971eb0cb..c9a2f87f91a7 100644
--- a/pkgs/development/python-modules/weconnect/default.nix
+++ b/pkgs/development/python-modules/weconnect/default.nix
@@ -25,12 +25,17 @@ buildPythonPackage rec {
   };
 
   propagatedBuildInputs = [
-    ascii-magic
     oauthlib
-    pillow
     requests
   ];
 
+  passthru.optional-dependencies = {
+    Images = [
+      ascii-magic
+      pillow
+    ];
+  };
+
   checkInputs = [
     pytest-httpserver
     pytestCheckHook
