From: "Jamie Quigley" <jamie@quigley.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aiohttp: remove dependency on gunicorn on aarch64-darwin
Date: Mon, 18 Jul 2022 09:01:45 +0000
Message-ID: <181924.patch.fc250b3c8e33@nixpkgs.nixlore.dev>
In-Reply-To: <181924@nixpkgs.nixlore.dev>
References: <181924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181924/commits/fc250b3c8e3315783ef9a1cfda972902a7b2f9a1
X-GitHub-Login: Sciencentistguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Transitively depends on pyopenssl, which is broken.

See: https://github.com/pyca/pyopenssl/issues/873
---
 pkgs/development/python-modules/aiohttp/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/aiohttp/default.nix b/pkgs/development/python-modules/aiohttp/default.nix
index bca1f6002f4e..66e9c159f6f6 100644
--- a/pkgs/development/python-modules/aiohttp/default.nix
+++ b/pkgs/development/python-modules/aiohttp/default.nix
@@ -63,13 +63,13 @@ buildPythonPackage rec {
   checkInputs = [
     async_generator
     freezegun
-    gunicorn
     pytest-mock
     pytestCheckHook
     re-assert
   ] ++ lib.optionals (!(stdenv.isDarwin && stdenv.isAarch64)) [
     # Optional test dependency. Depends indirectly on pyopenssl, which is
     # broken on aarch64-darwin.
+    gunicorn
     trustme
   ];
 
