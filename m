From: "John Soo" <john.soo@arista.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/24] arangodb: annotate gcc10Stdenv reasoning
Date: Wed, 05 Oct 2022 23:46:47 +0000
Message-ID: <194670.patch.9f1e7c2f69ec@nixpkgs.nixlore.dev>
In-Reply-To: <194670@nixpkgs.nixlore.dev>
References: <194670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194670/commits/9f1e7c2f69eccffbbeb0acdc13d84e8c844e0025
X-GitHub-Login: jsoo1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Robert Scott <code@humanleg.org.uk>
---
 pkgs/servers/nosql/arangodb/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/servers/nosql/arangodb/default.nix b/pkgs/servers/nosql/arangodb/default.nix
index a56da1932a3e..b4c5cda19594 100644
--- a/pkgs/servers/nosql/arangodb/default.nix
+++ b/pkgs/servers/nosql/arangodb/default.nix
@@ -12,6 +12,8 @@
 , which
 }:
 
+# Arango 3.10.0 officially only supports gcc11+, but seems to compile
+# with 10
 gcc10Stdenv.mkDerivation rec {
   pname = "arangodb";
   version = "3.10.0";
