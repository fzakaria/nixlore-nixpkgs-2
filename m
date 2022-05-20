From: "Kai Wohlfahrt" <kai@charmtx.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packagesaiohttp: remove trustme test dependency
Date: Fri, 20 May 2022 22:08:48 +0000
Message-ID: <173809.patch.e724ef20f899@nixpkgs.nixlore.dev>
In-Reply-To: <173809@nixpkgs.nixlore.dev>
References: <173809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173809/commits/e724ef20f899bf82fa99eb5c1c94df3ebfc7aaaf
X-GitHub-Login: kwohlfahrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is an optional test dependency dependency is no longer needed, and
makes the package unbuildable on aarch64-darwin, as it transitively
depends on pyopenssl, which is marked broken.
---
 pkgs/development/python-modules/aiohttp/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/aiohttp/default.nix b/pkgs/development/python-modules/aiohttp/default.nix
index 660e205fb482..bca1f6002f4e 100644
--- a/pkgs/development/python-modules/aiohttp/default.nix
+++ b/pkgs/development/python-modules/aiohttp/default.nix
@@ -67,6 +67,9 @@ buildPythonPackage rec {
     pytest-mock
     pytestCheckHook
     re-assert
+  ] ++ lib.optionals (!(stdenv.isDarwin && stdenv.isAarch64)) [
+    # Optional test dependency. Depends indirectly on pyopenssl, which is
+    # broken on aarch64-darwin.
     trustme
   ];
 
