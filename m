From: "Izorkin" <izorkin@elven.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phpExtensions.ftp: enable FTPS support
Date: Thu, 03 Dec 2020 17:18:05 +0000
Message-ID: <105808.patch.393183a9b0ca@nixpkgs.nixlore.dev>
In-Reply-To: <105808@nixpkgs.nixlore.dev>
References: <105808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105808/commits/393183a9b0ca0baf78837e2f9a8b668813302d86
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/php-packages.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
index d5bebb9bd847..15428a445ce1 100644
--- a/pkgs/top-level/php-packages.nix
+++ b/pkgs/top-level/php-packages.nix
@@ -274,7 +274,8 @@ in
       { name = "ffi"; buildInputs = [ libffi ]; enable = lib.versionAtLeast php.version "7.4"; }
       { name = "fileinfo"; buildInputs = [ pcre' ]; }
       { name = "filter"; buildInputs = [ pcre' ]; }
-      { name = "ftp"; buildInputs = [ openssl ]; }
+      { name = "ftp"; buildInputs = [ openssl ];
+        patchPhase = ''substituteInPlace config.m4 --replace '"$PHP_OPENSSL_DIR"' '"${openssl}"' ''; }
       { name = "gd";
         buildInputs = [ zlib gd ];
         configureFlags = [
