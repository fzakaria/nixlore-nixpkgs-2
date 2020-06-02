From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] php: build from github source
Date: Tue, 02 Jun 2020 19:59:37 +0000
Message-ID: <89329.c637774075@nixpkgs.nixlore.dev>
In-Reply-To: <89329@nixpkgs.nixlore.dev>
References: <89329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89329#issuecomment-637774075
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NixOS/php who can check correct working of this patch:
```
diff --git a/pkgs/development/interpreters/php/default.nix b/pkgs/development/interpreters/php/default.nix
index 548aaec89cb..1c0fed6b3be 100644
--- a/pkgs/development/interpreters/php/default.nix
+++ b/pkgs/development/interpreters/php/default.nix
@@ -197,12 +197,7 @@ let

           postPatch = ''
             # Don't record the configure flags since this causes unnecessary runtime dependencies
-            for i in main/build-defs.h.in scripts/php-config.in; do
-              substituteInPlace $i \
-                --replace '@CONFIGURE_COMMAND@' '(omitted)' \
-                --replace '@CONFIGURE_OPTIONS@' "" \
-                --replace '@PHP_LDFLAGS@' ""
-            done
+            substituteInPlace main/build-defs.h.in --replace '@CONFIGURE_COMMAND@' '(omitted)'
           '' + lib.optionalString (lib.versionOlder version "7.4") ''
             # https://bugs.php.net/bug.php?id=79159
             substituteInPlace ./acinclude.m4 --replace "AC_PROG_YACC" "AC_CHECK_PROG(YACC, bison, bison)"
diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
index fd372c1e030..b08bd5ba8e6 100644
```
No build errors.
This code is added in this commit - https://github.com/NixOS/nixpkgs/commit/64b3974d1361cdc436d13b624b69b0e7cc1014e9#diff-e3f1a5e8a80452693ffb5de49ae02c5bR251-R258
