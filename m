From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Revert "pkgsStatic.gsasl: fix build"
Date: Tue, 02 May 2023 08:58:34 +0000
Message-ID: <229439.patch.dffd22695990@nixpkgs.nixlore.dev>
In-Reply-To: <229439@nixpkgs.nixlore.dev>
References: <229439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229439/commits/dffd22695990a6887733b1c8ecdb9cf8b681d480
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 248efc2b1792b8db75138bf36ff779778674e6ed.

The musl bug has now been fixed.
---
 pkgs/development/libraries/gsasl/default.nix |  6 ------
 pkgs/development/libraries/gsasl/gsasl.patch | 21 --------------------
 2 files changed, 27 deletions(-)
 delete mode 100644 pkgs/development/libraries/gsasl/gsasl.patch

diff --git a/pkgs/development/libraries/gsasl/default.nix b/pkgs/development/libraries/gsasl/default.nix
index b9b57de4274a..8b9089273032 100644
--- a/pkgs/development/libraries/gsasl/default.nix
+++ b/pkgs/development/libraries/gsasl/default.nix
@@ -11,12 +11,6 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "sha256-1FtWLhO9E7n8ILNy9LUyaXQM9iefg28JzhG50yvO4HU=";
   };
 
-  # This is actually bug in musl. It is already fixed in trunc and
-  # this patch won't be necessary with musl > 1.2.3.
-  #
-  # https://git.musl-libc.org/cgit/musl/commit/?id=b50eb8c36c20f967bd0ed70c0b0db38a450886ba
-  patches = lib.optional stdenv.hostPlatform.isMusl ./gsasl.patch;
-
   buildInputs = [ libidn libkrb5 ];
 
   configureFlags = [ "--with-gssapi-impl=mit" ];
diff --git a/pkgs/development/libraries/gsasl/gsasl.patch b/pkgs/development/libraries/gsasl/gsasl.patch
deleted file mode 100644
index 572d3034967e..000000000000
--- a/pkgs/development/libraries/gsasl/gsasl.patch
+++ /dev/null
@@ -1,21 +0,0 @@
-GNU libc and Musl libc have different ideas what
-
-    strverscmp("UNKNOWN", "2.2.0")
-
-should return. Hopefully nobody depend on this particular behaviour in
-practice.
-
---- a/tests/version.c	1970-01-01 00:00:00.000000000 -0000
-+++ b/tests/version.c	1970-01-01 00:00:00.000000000 -0000
-@@ -111,11 +111,5 @@
-       exit_code = EXIT_FAILURE;
-     }
- 
--  if (gsasl_check_version ("UNKNOWN"))
--    {
--      printf ("FAIL: gsasl_check_version (UNKNOWN)\n");
--      exit_code = EXIT_FAILURE;
--    }
--
-   return exit_code;
- }
