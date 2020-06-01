From: "Izorkin" <izorkin@elven.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] php: fix check bison
Date: Mon, 01 Jun 2020 21:25:36 +0000
Message-ID: <89329.patch.0df34e2067d2@nixpkgs.nixlore.dev>
In-Reply-To: <89329@nixpkgs.nixlore.dev>
References: <89329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89329/commits/0df34e2067d2bf25e4eb3bfbd2b9fc13dd14251a
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/php/generic.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/interpreters/php/generic.nix b/pkgs/development/interpreters/php/generic.nix
index eaed9ed15e3b..dd2cf0c466ce 100644
--- a/pkgs/development/interpreters/php/generic.nix
+++ b/pkgs/development/interpreters/php/generic.nix
@@ -209,6 +209,11 @@ let
 
           hardeningDisable = [ "bindnow" ];
 
+          postPatch = lib.optionalString (lib.versionOlder version "7.4") ''
+            # https://bugs.php.net/bug.php?id=79159
+            substituteInPlace ./acinclude.m4 --replace "AC_PROG_YACC" "AC_CHECK_PROG(YACC, bison, bison)"
+          '';
+
           preConfigure =
           # Don't record the configure flags since this causes unnecessary
           # runtime dependencies
