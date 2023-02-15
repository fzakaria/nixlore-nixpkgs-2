From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python310Packages.pyopenuv: add patch to remove asynctest
Date: Wed, 15 Feb 2023 23:04:05 +0000
Message-ID: <216545.patch.0633461889a4@nixpkgs.nixlore.dev>
In-Reply-To: <216545@nixpkgs.nixlore.dev>
References: <216545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216545/commits/0633461889a4916bad1f4665699812dbffaad7e5
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyopenuv/default.nix | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyopenuv/default.nix b/pkgs/development/python-modules/pyopenuv/default.nix
index 7844a20191f1..05b8793c73fb 100644
--- a/pkgs/development/python-modules/pyopenuv/default.nix
+++ b/pkgs/development/python-modules/pyopenuv/default.nix
@@ -1,10 +1,10 @@
 { lib
 , aiohttp
 , aresponses
-, asynctest
 , backoff
 , buildPythonPackage
 , fetchFromGitHub
+, fetchpatch
 , poetry-core
 , pytest-aiohttp
 , pytest-asyncio
@@ -26,6 +26,15 @@ buildPythonPackage rec {
     hash = "sha256-EiTTck6hmOGSQ7LyZsbhnH1zgkH8GccejLdJaH2m0F8=";
   };
 
+  patches = [
+    # Remove asynctest, https://github.com/bachya/pyopenuv/pull/108
+    (fetchpatch {
+      name = "remove-asynctest.patch";
+      url = "https://github.com/bachya/pyopenuv/commit/af15736b0d82ef811c3f380f5da32007752644fe.patch";
+      hash = "sha256-5uQS3DoM91mhfyxLTNii3JBxwXIDK4/GwtadkVagjuw=";
+    })
+  ];
+
   nativeBuildInputs = [
     poetry-core
   ];
@@ -37,7 +46,6 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     aresponses
-    asynctest
     pytest-asyncio
     pytest-aiohttp
     pytestCheckHook
