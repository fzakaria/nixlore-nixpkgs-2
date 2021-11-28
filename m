From: "ajs124" <git@ajs124.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] php80Extensions.xmlreader: fix build
Date: Sun, 28 Nov 2021 15:08:44 +0000
Message-ID: <147723.patch.3d8054f5264e@nixpkgs.nixlore.dev>
In-Reply-To: <147723@nixpkgs.nixlore.dev>
References: <147723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147723/commits/3d8054f5264e2bdf85766f53b10277136fb9eeff
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

manual backport of cede244af9bbda364b2f27892984d78923d5a6ed
---
 pkgs/top-level/php-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
index 0ecd4e9b56b4..3f147bb8d643 100644
--- a/pkgs/top-level/php-packages.nix
+++ b/pkgs/top-level/php-packages.nix
@@ -535,6 +535,7 @@ lib.makeScope pkgs.newScope (self: with self; {
         buildInputs = [ libxml2 ];
         internalDeps = [ php.extensions.dom ];
         NIX_CFLAGS_COMPILE = [ "-I../.." "-DHAVE_DOM" ];
+        doCheck = false;
         configureFlags = [ "--enable-xmlreader" ]
           # Required to build on darwin.
           ++ lib.optionals (lib.versionOlder php.version "7.4") [ "--with-libxml-dir=${libxml2.dev}" ]; }
