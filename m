From: "Izorkin" <izorkin@elven.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] php.extensions: fix check bison
Date: Mon, 01 Jun 2020 21:25:41 +0000
Message-ID: <89329.patch.427629a5b5fc@nixpkgs.nixlore.dev>
In-Reply-To: <89329@nixpkgs.nixlore.dev>
References: <89329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89329/commits/427629a5b5fc24003f24a7b0c7c915e9b6c3e907
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/php-packages.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
index 6922f87343bf..92fd27dc187c 100644
--- a/pkgs/top-level/php-packages.nix
+++ b/pkgs/top-level/php-packages.nix
@@ -207,7 +207,13 @@ in
         zendExtension doCheck;
 
       prePatch = "pushd ../..";
-      postPatch = "popd";
+      postPatch = ''
+        popd
+      ''
+      # https://bugs.php.net/bug.php?id=79159
+      + lib.optionalString (lib.versionOlder php.version "7.4") ''
+        substituteInPlace ./acinclude.m4 --replace "AC_PROG_YACC" "AC_CHECK_PROG(YACC, bison, bison)"
+      '';
 
       preConfigure =
       # A wrapper around Autoconf that generates files to build PHP on *nix systems
