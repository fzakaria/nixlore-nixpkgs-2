From: =?utf-8?q?Stanis=C5=82aw_Pitucha?= <git@viraptor.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] link-grammar: not broken on darwin
Date: Fri, 24 Mar 2023 07:59:07 +0000
Message-ID: <222861.patch.304c2c58ea34@nixpkgs.nixlore.dev>
In-Reply-To: <222861@nixpkgs.nixlore.dev>
References: <222861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222861/commits/304c2c58ea34bdbf1d1d7f892e0038d1531feb03
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was marked broken in a tree-wide update some time ago. It builds
and seems to start just fine now.
---
 pkgs/tools/text/link-grammar/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/tools/text/link-grammar/default.nix b/pkgs/tools/text/link-grammar/default.nix
index 28cd894393ee..0406c41d1a88 100644
--- a/pkgs/tools/text/link-grammar/default.nix
+++ b/pkgs/tools/text/link-grammar/default.nix
@@ -54,7 +54,6 @@ link-grammar = stdenv.mkDerivation rec {
   };
 
   meta = with lib; {
-    broken = stdenv.isDarwin;
     description = "A Grammar Checking library";
     homepage = "https://www.abisource.com/projects/link-grammar/";
     changelog = "https://github.com/opencog/link-grammar/blob/link-grammar-${version}/ChangeLog";
