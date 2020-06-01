From: "Izorkin" <izorkin@elven.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] php.extensions: fix patch phase
Date: Mon, 01 Jun 2020 21:25:42 +0000
Message-ID: <89329.patch.d9a8c1beb2bc@nixpkgs.nixlore.dev>
In-Reply-To: <89329@nixpkgs.nixlore.dev>
References: <89329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89329/commits/d9a8c1beb2bcfbfe7fdc2dbc8b4e45a30ab3854d
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/php-packages.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
index 92fd27dc187c..9b19bcd69995 100644
--- a/pkgs/top-level/php-packages.nix
+++ b/pkgs/top-level/php-packages.nix
@@ -206,12 +206,9 @@ in
       inherit configureFlags internalDeps buildInputs
         zendExtension doCheck;
 
-      prePatch = "pushd ../..";
-      postPatch = ''
-        popd
-      ''
+      postPatch =
       # https://bugs.php.net/bug.php?id=79159
-      + lib.optionalString (lib.versionOlder php.version "7.4") ''
+        lib.optionalString (lib.versionOlder php.version "7.4") ''
         substituteInPlace ./acinclude.m4 --replace "AC_PROG_YACC" "AC_CHECK_PROG(YACC, bison, bison)"
       '';
 
