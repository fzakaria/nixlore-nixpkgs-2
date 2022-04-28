From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] db-4.8.nix: add -Wno-format-security if hostPlatform.isStatic
Date: Thu, 28 Apr 2022 09:31:02 +0000
Message-ID: <170753.patch.c5ad25731fc5@nixpkgs.nixlore.dev>
In-Reply-To: <170753@nixpkgs.nixlore.dev>
References: <170753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170753/commits/c5ad25731fc5ebfd204aa59a0b8b22aa10ad0f7d
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without this commit, pkgsStatic.db48 fails to build with:

  ../dist/../crypto/aes_method.c: In function '__aes_err':
  ../dist/../crypto/aes_method.c:270:2: error: format not a string literal and no format arguments [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wformat-security-Werror=format-security8;;]
     270 |  __db_errx(env, errstr);
         |  ^~~~~~~~~
---
 pkgs/development/libraries/db/db-4.8.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/libraries/db/db-4.8.nix b/pkgs/development/libraries/db/db-4.8.nix
index 5cf9200a9ab9..582d9faf99d2 100644
--- a/pkgs/development/libraries/db/db-4.8.nix
+++ b/pkgs/development/libraries/db/db-4.8.nix
@@ -7,4 +7,11 @@ import ./generic.nix (args // {
 
   drvArgs.hardeningDisable = [ "format" ];
   drvArgs.doCheck = false;
+
+  # crypto/aes_method.c:270 fails -Wformat-security.  This file is
+  # included only in static builds.  It is not sufficient to add
+  # hardeningDisable=["format"] -- that merely omits the
+  # "-Wformat-security" flag.  To get the static build to complete we
+  # must go further and disable it.
+  drvArgs.NIX_CFLAGS_COMPILE = lib.optionals stdenv.hostPlatform.isStatic [ "-Wno-format-security" ];
 })
