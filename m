From: "John Soo" <john.soo@arista.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/24] arangodb: additional cmake flags for releases
Date: Wed, 05 Oct 2022 23:46:51 +0000
Message-ID: <194670.patch.2f6e24b810ae@nixpkgs.nixlore.dev>
In-Reply-To: <194670@nixpkgs.nixlore.dev>
References: <194670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194670/commits/2f6e24b810aebf1ab37935f76e6aff6f45b771dd
X-GitHub-Login: jsoo1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From https://www.arangodb.com/docs/stable/installation-compiling-debian.html
---
 pkgs/servers/nosql/arangodb/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/nosql/arangodb/default.nix b/pkgs/servers/nosql/arangodb/default.nix
index b83d837721a8..789f6d391f7e 100644
--- a/pkgs/servers/nosql/arangodb/default.nix
+++ b/pkgs/servers/nosql/arangodb/default.nix
@@ -41,7 +41,11 @@ gcc10Stdenv.mkDerivation rec {
     substituteInPlace js/server/server.js --replace "require('@arangodb').checkAvailableVersions();" ""
   '';
 
-  cmakeFlags = [ "-DUSE_MAINTAINER_MODE=OFF" ];
+  cmakeFlags = [
+    "-DUSE_MAINTAINER_MODE=OFF"
+    "-DUSE_GOOGLE_TESTS=off"
+    "-DCMAKE_BUILD_TYPE=RelWithDebInfo"
+  ];
 
   meta = with lib; {
     homepage = "https://www.arangodb.com";
