From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] php82Packages.psql: fix build after postgres output split
Date: Sun, 03 Sep 2023 15:34:59 +0000
Message-ID: <253149.patch.b7b11473d57e@nixpkgs.nixlore.dev>
In-Reply-To: <253149@nixpkgs.nixlore.dev>
References: <253149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253149/commits/b7b11473d57eea3b8704c52ccb7fa3c0904b247a
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/php-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
index 33f0969a037ad..3fb4e84d38ebe 100644
--- a/pkgs/top-level/php-packages.nix
+++ b/pkgs/top-level/php-packages.nix
@@ -510,7 +510,7 @@ lib.makeScope pkgs.newScope (self: with self; {
         {
           name = "pgsql";
           buildInputs = [ pcre2 ];
-          configureFlags = [ "--with-pgsql=${postgresql}" ];
+          configureFlags = [ "--with-pgsql=${postgresql.dev}" ];
           doCheck = false;
         }
         { name = "posix"; doCheck = false; }
