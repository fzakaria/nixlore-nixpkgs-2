From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] inspircd, inspircdMinimal: 3.14.0 -> 3.15.0
Date: Sun, 01 Jan 2023 14:37:16 +0000
Message-ID: <208627.patch.ac443e983aba@nixpkgs.nixlore.dev>
In-Reply-To: <208627@nixpkgs.nixlore.dev>
References: <208627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208627/commits/ac443e983abab8c81bd6f532215577884a3d44f4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds new regex_pcre2 module, enabled by default.

https://docs.inspircd.org/3/change-log/#inspircd-3150

Co-authored-by: sternenseemann <sternenseemann@systemli.org>
---
 pkgs/servers/irc/inspircd/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/irc/inspircd/default.nix b/pkgs/servers/irc/inspircd/default.nix
index 8f2d607d1a44..c8a9e12631e4 100644
--- a/pkgs/servers/irc/inspircd/default.nix
+++ b/pkgs/servers/irc/inspircd/default.nix
@@ -50,6 +50,7 @@ let
     "mysql"
     "pgsql"
     "regex_pcre"
+    "regex_pcre2"
     "regex_re2"
     "regex_tre"
     "sqlite3"
@@ -69,6 +70,7 @@ in
 , postgresql
 , libmysqlclient
 , pcre
+, pcre2
 , tre
 , re2
 , sqlite
@@ -97,6 +99,7 @@ let
     mysql           = [ libmysqlclient ];
     pgsql           = [ postgresql ];
     regex_pcre      = [ pcre ];
+    regex_pcre2     = [ pcre2 ];
     regex_re2       = [ re2 ];
     regex_tre       = [ tre ];
     sqlite3         = [ sqlite ];
@@ -142,13 +145,13 @@ in
 
 stdenv.mkDerivation rec {
   pname = "inspircd";
-  version = "3.14.0";
+  version = "3.15.0";
 
   src = fetchFromGitHub {
     owner = pname;
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-xrS/lvXHMVdtKta+57Vu4HygAuALFj+odJi8ScyrLGQ=";
+    sha256 = "sha256-4n9Tj+xTmPRPisiFjlyx7kYfReonIxoCWu18XWfEXY0=";
   };
 
   outputs = [ "bin" "lib" "man" "doc" "out" ];
