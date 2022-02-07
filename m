From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postfix: 3.6.4 -> 3.7.0
Date: Mon, 07 Feb 2022 01:45:00 +0000
Message-ID: <158423.patch.93fa116cae77@nixpkgs.nixlore.dev>
In-Reply-To: <158423@nixpkgs.nixlore.dev>
References: <158423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158423/commits/93fa116cae779e6155914a3dc49e1700dce22693
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

http://www.postfix.org/announcements/postfix-3.7.0.html
---
 pkgs/servers/mail/postfix/default.nix | 4 ++--
 pkgs/top-level/all-packages.nix       | 7 ++++++-
 2 files changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/mail/postfix/default.nix b/pkgs/servers/mail/postfix/default.nix
index 064d138d3985..d50cd1fcd5bb 100644
--- a/pkgs/servers/mail/postfix/default.nix
+++ b/pkgs/servers/mail/postfix/default.nix
@@ -24,11 +24,11 @@ let
 
 in stdenv.mkDerivation rec {
   pname = "postfix";
-  version = "3.6.4";
+  version = "3.7.0";
 
   src = fetchurl {
     url = "http://cdn.postfix.johnriley.me/mirrors/postfix-release/official/${pname}-${version}.tar.gz";
-    hash = "sha256-jeBhnc8vp8IVqAz4S4KrcWMdTUciy6CUlyXOPhgDHU4=";
+    hash = "sha256-ZFxqdJWXA/jf9baWst8ui8DJGsUwEnohyZjj3vu5Uow=";
   };
 
   nativeBuildInputs = [ makeWrapper m4 ];
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0e1788cb1e57..64bee306f1c7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21580,7 +21580,12 @@ with pkgs;
 
   popa3d = callPackage ../servers/mail/popa3d { };
 
-  postfix = callPackage ../servers/mail/postfix { };
+  postfix = callPackage ../servers/mail/postfix {
+    cyrus_sasl = cyrus_sasl.override { openssl = openssl_3_0; };
+    openldap = openldap.override { openssl = openssl_3_0; };
+    openssl = openssl_3_0;
+    pcre = pcre2;
+  };
 
   postfixadmin = callPackage ../servers/postfixadmin { };
 
