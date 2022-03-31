From: "Erin Kim" <79354991+oati@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] revert commit bf149c4
Date: Thu, 31 Mar 2022 16:42:26 +0000
Message-ID: <166594.patch.562bfb30e7b3@nixpkgs.nixlore.dev>
In-Reply-To: <166594@nixpkgs.nixlore.dev>
References: <166594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166594/commits/562bfb30e7b3b7bb4d22447982a451dc634a73dd
X-GitHub-Login: oati
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sanic/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/sanic/default.nix b/pkgs/development/python-modules/sanic/default.nix
index 63c24e9936fc..660ca5de80bf 100644
--- a/pkgs/development/python-modules/sanic/default.nix
+++ b/pkgs/development/python-modules/sanic/default.nix
@@ -13,7 +13,6 @@
 , pytest-sugar
 , pytestCheckHook
 , pythonOlder
-, pythonAtLeast
 , sanic-routing
 , sanic-testing
 , ujson
@@ -27,8 +26,7 @@ buildPythonPackage rec {
   version = "21.12.1";
   format = "setuptools";
 
-  disabled = pythonOlder "3.7" ||
-    pythonAtLeast "3.10";  # see GHSA-7p79-6x2v-5h88
+  disabled = pythonOlder "3.7";
 
   src = fetchFromGitHub {
     owner = "sanic-org";
