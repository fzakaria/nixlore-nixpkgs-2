From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.psycopg: use proper shared library extension
Date: Sat, 13 Aug 2022 21:32:20 +0000
Message-ID: <186513.patch.999916d802c8@nixpkgs.nixlore.dev>
In-Reply-To: <186513@nixpkgs.nixlore.dev>
References: <186513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186513/commits/999916d802c8b4121323043bb19af73ace649c1e
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes: #185918
---
 pkgs/development/python-modules/psycopg/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/psycopg/default.nix b/pkgs/development/python-modules/psycopg/default.nix
index 23e0f0bc0f9a..6c80ab10f745 100644
--- a/pkgs/development/python-modules/psycopg/default.nix
+++ b/pkgs/development/python-modules/psycopg/default.nix
@@ -1,4 +1,5 @@
 { lib
+, stdenv
 , buildPythonPackage
 , fetchFromGitHub
 , fetchurl
@@ -59,7 +60,7 @@ buildPythonPackage {
   patches = [
     (substituteAll {
       src = ./libpq.patch;
-      libpq = "${postgresql.lib}/lib/libpq.so";
+      libpq = "${postgresql.lib}/lib/libpq${stdenv.hostPlatform.extensions.sharedLibrary}";
     })
   ];
 
