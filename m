From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cups: enable tests
Date: Sat, 03 Jun 2023 11:53:40 +0000
Message-ID: <235748.patch.7bdd226a206a@nixpkgs.nixlore.dev>
In-Reply-To: <235748@nixpkgs.nixlore.dev>
References: <235748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235748/commits/7bdd226a206a7ade932915f3ca7ebd4ab031630e
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/cups/default.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/misc/cups/default.nix b/pkgs/misc/cups/default.nix
index 194074ce9cb6..e099f1554dd5 100644
--- a/pkgs/misc/cups/default.nix
+++ b/pkgs/misc/cups/default.nix
@@ -19,6 +19,8 @@
 , libpaper ? null
 , coreutils
 , nixosTests
+, hostname
+, iconv
 }:
 
 stdenv.mkDerivation rec {
@@ -143,6 +145,16 @@ stdenv.mkDerivation rec {
     ;
   };
 
+  doCheck = !stdenv.isDarwin;  # some locale tests fail on darwin
+  nativeCheckInputs = [
+    hostname
+  ] ++ lib.optionals stdenv.isDarwin [
+    iconv
+  ];
+  preCheck = ''
+    export CUPS_TESTBASE=$(mktemp -d)
+  '';
+
   meta = with lib; {
     homepage = "https://openprinting.github.io/cups/";
     description = "Standards-based printing system for UNIX";
