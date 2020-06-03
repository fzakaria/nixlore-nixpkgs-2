From: "Andreas Wiese" <aw-nixos@meterriblecrew.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] sope: add support for SMTP-STARTTLS/SMTP-SSL
Date: Wed, 03 Jun 2020 07:36:03 +0000
Message-ID: <89390.patch.e7c53c0264b1@nixpkgs.nixlore.dev>
In-Reply-To: <89390@nixpkgs.nixlore.dev>
References: <89390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89390/commits/e7c53c0264b1449d17b48821dc708996dbf152a7
X-GitHub-Login: herrwiese
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/sope/default.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/sope/default.nix b/pkgs/development/libraries/sope/default.nix
index 9d0b3bf76b36..5d179cfc93c9 100644
--- a/pkgs/development/libraries/sope/default.nix
+++ b/pkgs/development/libraries/sope/default.nix
@@ -1,4 +1,4 @@
-{ gnustep, lib, fetchFromGitHub , libxml2, openssl_1_1
+{ gnustep, lib, fetchFromGitHub, fetchpatch, libxml2, openssl_1_1
 , openldap, mysql, libmysqlclient, postgresql }: with lib; gnustep.stdenv.mkDerivation rec {
   pname = "sope";
   version = "4.3.2";
@@ -16,6 +16,14 @@
     ++ optionals (mysql != null) [ libmysqlclient mysql ]
     ++ optional (postgresql != null) postgresql);
 
+  patches = [
+    # SSL/STARTTLS support for SMTP; merged upstream, will be available in next official release
+    (fetchpatch {
+      url = "https://github.com/inverse-inc/sope/commit/45c1819d71bd8c7d14719a687cde5e12ed8800d9.diff";
+      sha256 = "0ybg8y17hzsp3pxg5nc25nihcv4yjsk221cjlbljwvks92gnqihq";
+    })
+  ];
+
   postPatch = ''
     # Exclude NIX_ variables
     sed -i 's/grep GNUSTEP_/grep ^GNUSTEP_/g' configure
