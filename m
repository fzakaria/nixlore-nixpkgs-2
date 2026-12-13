From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 60/66] python3Packages.pyemoncms: disable test_raise_client_error on darwin
Date: Sun, 13 Dec 2026 20:12:57 +0000
Message-ID: <601992.patch.0dff1945398c@nixpkgs.nixlore.dev>
In-Reply-To: <601992@nixpkgs.nixlore.dev>
References: <601992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601992/commits/0dff1945398c16c17eb8b8ecb55ed9cdfa4fd4b4
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyemoncms/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/pyemoncms/default.nix b/pkgs/development/python-modules/pyemoncms/default.nix
index f71998980556..849302df199d 100644
--- a/pkgs/development/python-modules/pyemoncms/default.nix
+++ b/pkgs/development/python-modules/pyemoncms/default.nix
@@ -6,6 +6,7 @@
   aiohttp,
   pytest-aiohttp,
   pytestCheckHook,
+  stdenv,
 }:
 
 buildPythonPackage rec {
@@ -36,6 +37,10 @@ buildPythonPackage rec {
   disabledTests = [
     # requires networking
     "test_timeout"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    # logs an unclosed client session in the sandbox
+    "test_raise_client_error"
   ];
 
   meta = {
