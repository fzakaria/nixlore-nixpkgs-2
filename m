From: "Keegan Carruthers-Smith" <keegan.csmith@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/development/python-modules/readability-lxml/default.nix
Date: Sun, 20 Aug 2023 19:43:23 +0000
Message-ID: <250407.patch.262ff67b07ee@nixpkgs.nixlore.dev>
In-Reply-To: <250407@nixpkgs.nixlore.dev>
References: <250407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250407/commits/262ff67b07ee70ad6cb53b761768f1001d0c2e3c
X-GitHub-Login: keegancsmith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: OTABI Tomoya <tomoya.otabi@gmail.com>
---
 pkgs/development/python-modules/readability-lxml/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/readability-lxml/default.nix b/pkgs/development/python-modules/readability-lxml/default.nix
index f7280160d116..6b04c0f1cd91 100644
--- a/pkgs/development/python-modules/readability-lxml/default.nix
+++ b/pkgs/development/python-modules/readability-lxml/default.nix
@@ -31,7 +31,7 @@ buildPythonPackage rec {
     timeout-decorator
   ];
 
-  disabledTests = [
+  disabledTests = lib.optionals stdenv.isDarwin [
     # Test is broken on darwin. Fix in master from https://github.com/buriy/python-readability/pull/178
     "test_many_repeated_spaces"
   ];
