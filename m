From: "John Soo" <john.soo@arista.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 026/100] arangodb: annotate gcc10Stdenv reasoning
Date: Fri, 11 Aug 2023 18:32:01 +0000
Message-ID: <248568.patch.b688c426bdf6@nixpkgs.nixlore.dev>
In-Reply-To: <248568@nixpkgs.nixlore.dev>
References: <248568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248568/commits/b688c426bdf6c7db247ec89662f80907b4da969d
X-GitHub-Login: arunabh98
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
