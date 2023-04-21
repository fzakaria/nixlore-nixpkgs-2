From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python311Packages.fastapi: Fix build
Date: Fri, 21 Apr 2023 16:45:33 +0000
Message-ID: <227465.patch.5f196882beff@nixpkgs.nixlore.dev>
In-Reply-To: <227465@nixpkgs.nixlore.dev>
References: <227465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227465/commits/5f196882beff689c87d34b9a70ba4cc1dfea3c53
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After extracting pydantic's optional dependencies, fastapi tests
started failing due to missing email validation support in pydantic.

Injecting the pydantic[email] extra resolves that.
---
 pkgs/development/python-modules/fastapi/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/fastapi/default.nix b/pkgs/development/python-modules/fastapi/default.nix
index fec7d7b6a6dd..cee29c5eba63 100644
--- a/pkgs/development/python-modules/fastapi/default.nix
+++ b/pkgs/development/python-modules/fastapi/default.nix
@@ -61,7 +61,9 @@ buildPythonPackage rec {
     pytest-asyncio
     sqlalchemy
     trio
-  ] ++ passlib.optional-dependencies.bcrypt;
+  ]
+  ++ passlib.optional-dependencies.bcrypt
+  ++ pydantic.optional-dependencies.email;
 
   pytestFlagsArray = [
     # ignoring deprecation warnings to avoid test failure from
