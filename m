From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] php fileinfo extension: avoid tests on aarch64-linux
Date: Wed, 15 Dec 2021 08:29:59 +0000
Message-ID: <150805.patch.22d3f6ebd6f1@nixpkgs.nixlore.dev>
In-Reply-To: <150805@nixpkgs.nixlore.dev>
References: <150805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150805/commits/22d3f6ebd6f14adceab5aefdac64eaee055cd30b
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We ran into this broken test quite often on Hydra, e.g.
https://hydra.nixos.org/job/nixpkgs/trunk/php.aarch64-linux
https://hydra.nixos.org/job/nixos/release-21.05-aarch64/nixpkgs.php.aarch64-linux
and it can end up blocking even the `nixos-21.11` channel.
---
 pkgs/top-level/php-packages.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
index 6426b7846f5d..107b015be49b 100644
--- a/pkgs/top-level/php-packages.nix
+++ b/pkgs/top-level/php-packages.nix
@@ -275,7 +275,11 @@ lib.makeScope pkgs.newScope (self: with self; {
         }
         { name = "exif"; doCheck = false; }
         { name = "ffi"; buildInputs = [ libffi ]; enable = lib.versionAtLeast php.version "7.4"; }
-        { name = "fileinfo"; buildInputs = [ pcre2 ]; }
+        {
+          name = "fileinfo";
+          buildInputs = [ pcre2 ];
+          doCheck = !stdenv.isAarch64; # example: https://hydra.nixos.org/build/160271542
+        }
         { name = "filter"; buildInputs = [ pcre2 ]; }
         { name = "ftp"; buildInputs = [ openssl ]; }
         {
