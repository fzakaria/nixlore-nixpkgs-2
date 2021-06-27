From: "Elias Probst" <mail@eliasprobst.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] imapsync: apply nixpkgs-fmt
Date: Sun, 27 Jun 2021 21:29:21 +0000
Message-ID: <128462.patch.ce75072b80cf@nixpkgs.nixlore.dev>
In-Reply-To: <128462@nixpkgs.nixlore.dev>
References: <128462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128462/commits/ce75072b80cfb531a5c57d27f8d5a9560d16904b
X-GitHub-Login: eliasp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/imapsync/default.nix | 40 ++++++++++++++++++----
 1 file changed, 34 insertions(+), 6 deletions(-)

diff --git a/pkgs/tools/networking/imapsync/default.nix b/pkgs/tools/networking/imapsync/default.nix
index ccd8d8795ed2..4dce6ac74cbd 100644
--- a/pkgs/tools/networking/imapsync/default.nix
+++ b/pkgs/tools/networking/imapsync/default.nix
@@ -1,4 +1,4 @@
-{lib, stdenv, makeWrapper, fetchFromGitHub, perl, openssl, perlPackages, procps }:
+{ lib, stdenv, makeWrapper, fetchFromGitHub, perl, openssl, perlPackages, procps }:
 
 stdenv.mkDerivation rec {
   pname = "imapsync";
@@ -23,11 +23,39 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ makeWrapper ];
 
-  buildInputs = with perlPackages; [ perl openssl CGI EncodeIMAPUTF7 FileTail ModuleScanDeps PackageStashXS MailIMAPClient TermReadKey
-    IOSocketSSL DigestHMAC URI FileCopyRecursive IOTee UnicodeString
-    DataUniqid JSONWebToken TestMockGuard LWP CryptOpenSSLRSA
-    LWPProtocolHttps Readonly RegexpCommon SysMemInfo TestDeep TestFatal TestPod TestRequires TestMockObject ParseRecDescent
-    IOSocketInet6 NTLM
+  buildInputs = with perlPackages; [
+    perl
+    openssl
+    CGI
+    EncodeIMAPUTF7
+    FileTail
+    ModuleScanDeps
+    PackageStashXS
+    MailIMAPClient
+    TermReadKey
+    IOSocketSSL
+    DigestHMAC
+    URI
+    FileCopyRecursive
+    IOTee
+    UnicodeString
+    DataUniqid
+    JSONWebToken
+    TestMockGuard
+    LWP
+    CryptOpenSSLRSA
+    LWPProtocolHttps
+    Readonly
+    RegexpCommon
+    SysMemInfo
+    TestDeep
+    TestFatal
+    TestPod
+    TestRequires
+    TestMockObject
+    ParseRecDescent
+    IOSocketInet6
+    NTLM
   ] ++ [ procps ];
 
   meta = with lib; {
