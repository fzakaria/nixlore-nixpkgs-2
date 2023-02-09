From: =?utf-8?q?Sebastian_Reu=C3=9Fe?= <seb@schattenkopie.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spamassassin: add smoke-test
Date: Thu, 09 Feb 2023 08:08:57 +0000
Message-ID: <215464.patch.1b4409de8da3@nixpkgs.nixlore.dev>
In-Reply-To: <215464@nixpkgs.nixlore.dev>
References: <215464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215464/commits/1b4409de8da30078ab1e9dde0646bec4f0319e1e
X-GitHub-Login: eigengrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that this currently fails expectedly, since SpamAssassin generates and
compiles C code that makes use of crypt.h, which the SpamAssassin package
currently does not have access to.
---
 pkgs/servers/mail/spamassassin/default.nix | 23 +++++++++++++++++++++-
 1 file changed, 22 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/mail/spamassassin/default.nix b/pkgs/servers/mail/spamassassin/default.nix
index ef87288df29b..eb97cc5ff092 100644
--- a/pkgs/servers/mail/spamassassin/default.nix
+++ b/pkgs/servers/mail/spamassassin/default.nix
@@ -1,4 +1,14 @@
-{ lib, fetchurl, perlPackages, makeWrapper, gnupg, re2c, gcc, gnumake }:
+{ lib
+, fetchurl
+, perlPackages
+, makeWrapper
+, gnupg
+, re2c
+, gcc
+, gnumake
+, runCommand
+, spamassassin
+}:
 
 perlPackages.buildPerlPackage rec {
   pname = "SpamAssassin";
@@ -40,6 +50,17 @@ perlPackages.buildPerlPackage rec {
     done
   '';
 
+  passthru.tests.smoke-test = runCommand "spamassassin-smoke-test"
+    {
+      nativeBuildInputs = [ spamassassin ];
+    } ''
+    sa-compile \
+      -C ${spamassassin}/share/spamassassin \
+      --updatedir /tmp \
+      --siteconfigpath /tmp \
+      --cf 'body TEST_RULE /test/'
+  '';
+
   meta = {
     homepage = "https://spamassassin.apache.org/";
     description = "Open-Source Spam Filter";
