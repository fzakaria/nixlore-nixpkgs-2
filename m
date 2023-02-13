From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.awswrangler: don't use SPARQLWrapper alias
Date: Mon, 13 Feb 2023 04:06:28 +0000
Message-ID: <216116.patch.190386ce4632@nixpkgs.nixlore.dev>
In-Reply-To: <216116@nixpkgs.nixlore.dev>
References: <216116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216116/commits/190386ce4632895da663bf2539ba181145bb4308
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/awswrangler/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/awswrangler/default.nix b/pkgs/development/python-modules/awswrangler/default.nix
index 54de986d4c35..f1b937f3ecdc 100644
--- a/pkgs/development/python-modules/awswrangler/default.nix
+++ b/pkgs/development/python-modules/awswrangler/default.nix
@@ -1,5 +1,5 @@
 { backoff
-, SPARQLWrapper
+, sparqlwrapper
 , boto3
 , buildPythonPackage
 , fetchFromGitHub
@@ -75,7 +75,7 @@ buildPythonPackage rec {
 
   passthru.optional-dependencies = {
     sqlserver = [ pyodbc ];
-    sparql = [ SPARQLWrapper ];
+    sparql = [ sparqlwrapper ];
   };
 
   meta = {
